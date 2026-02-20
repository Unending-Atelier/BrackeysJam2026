extends Area3D
class_name interactable

@export var interactable_type: Global.types
@export var item_type: int
@export var item_label: Label3D 
@export var click_effect: CPUParticles2D 
 
@export var control_time : float = 0.3
@onready var cam: Camera3D = get_tree().get_first_node_in_group("cam") 
@onready var canv: CanvasLayer = get_tree().get_first_node_in_group("canvus") 
@onready var player: Node3D = get_tree().get_first_node_in_group("player")
@onready var main: Node3D = get_tree().get_first_node_in_group("main") 
@onready var delay: Timer = $delay
@export var active := true

@export var portal: Node3D 
@export var sf_animation_player: AnimationPlayer 
@export var run_character: Node3D
@export var shadow_fall: Node3D  
var sf_running: Node3D  
var player_fall := false 

func _ready() -> void:
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)
	Global.item_queue.connect(on_item_queue)
	if interactable_type == Global.types.item:
		item_label.text = " "
		item_label.show()

func on_body_entered(body: Node3D):
	if body.is_in_group("player"):
		if control_time != 0:
			canv.click_timer = control_time
			canv.can_click = false
			control_time = 0
 
		body.cant_move()
		match interactable_type:
			Global.types.item: 
				#Global.mini_game_open.emit(item_type)
				await get_tree().create_timer(1.0).timeout
				player.playback.travel("attack")
				get_parent().queue_free()
			Global.types.door:
				body.current_npc = self
				canv.show_inv(true)
			Global.types.npc:
				body.current_npc = self
				canv.show_inv(true)
			Global.types.wall:
				await get_tree().create_timer(1.0).timeout
				if sf_animation_player: 
					sf_animation_player.play("sf")
					await get_tree().create_timer(2.0).timeout
					get_parent().queue_free()
				if portal: 
					portal.show()
					await get_tree().create_timer(0.5).timeout
					player_fall = true
					player.arm.top_level = true
					await get_tree().create_timer(1.0).timeout
					player.arm.top_level = false
					player_fall = false
					canv.fade()
					shadow_fall.queue_free()
 
			Global.types.bus:
				if active:
					item_label.text = "end of phase 1"
					await get_tree().create_timer(1.0).timeout
					canv.fade()
					await get_tree().create_timer(1.0).timeout
					main.change_lvl(2)
 
				else:
					sf_running = run_character
					item_label.text = "wait for bus to arrive ..."
					player.playback.travel("run")
					player.moving = true
					canv.click_timer = 3.0
					canv.can_click = false
					set_deferred("monitoring", false)
					await get_tree().create_timer(2.0).timeout
					sf_running = null
					if run_character: 
						run_character.queue_free()
					set_deferred("monitoring", true)
					active = true
 
func _process(delta: float) -> void:
	if sf_running: 
		sf_running.position.x -= 0.08 
	if player_fall:
		player.position.y -= gravity * delta
		if shadow_fall:
			shadow_fall.position.y -= gravity * delta

func on_body_exited(body: Node3D):
	if body.is_in_group("player"):
		match interactable_type:
			Global.types.item:
				Global.mini_game_close.emit()
			Global.types.door:
				body.current_npc = null
				canv.show_inv(false)
			Global.types.npc:
				body.current_npc = null
				canv.show_inv(false)

func on_item_queue(type: int):
	if interactable_type == Global.types.item and type == item_type:
		if click_effect: 
			click_effect.position = cam.unproject_position(global_transform.origin)
			click_effect.restart()
		delay.start()
		await delay.timeout
		queue_free()
 
