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

@export var run_character: Node3D
@export var portal := false 
@export var sf_animation_player: AnimationPlayer 
@export var wall_line: String = ""
@export var npc_type: int

var player_fall := false 
var run_speed := 0.08
var bodies: Array[Node3D]

func _ready() -> void:
	set_process(false)
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)
 
func on_body_entered(body: Node3D):
	if body.is_in_group("player"):
		if !bodies.has(body):
			bodies.append(body)
 
		body.npc_player.play()
		body.current_npc = self
 
		if control_time != 0:
			canv.click_timer = control_time
			canv.can_click = false
			control_time = 0
 
		body.cant_move()
		match interactable_type:
			Global.types.item: 
				#Global.mini_game_open.emit(item_type)
				canv.click_timer = 1.5
				canv.can_click = false
				player.playback.travel("attack")
				await get_tree().create_timer(1.0).timeout
				get_parent().queue_free()
 
			Global.types.door:
				if run_character:
					run_speed *= 0.4
					set_process(true) 
					await get_tree().create_timer(1.5).timeout
					set_process(false)
					run_character.queue_free()
					await get_tree().create_timer(3.0).timeout
					canv.fade(true, true)
				else:
					canv.show_inv(true)
 
			Global.types.npc:
				body.cant_move()
				if npc_type == 0:
					Global.line.emit("You wanna go back to the other world already? Didn’t you just get here? Well, I guess you’re in luck, pal. I just so happen to have 2 portal device pieces in my pocket. Win my game twice, and you’ll be back there in no time.", 2, global_position, 4.0)
				else:
					Global.line.emit("Congrats! Here’s the first piece of the thingamajig. Ready for Round 2?", 2, global_position, 4.0)
				await get_tree().create_timer(2.0).timeout
				if not bodies.is_empty():
					Global.mini_game_open.emit(self)
 
			Global.types.wall:
				if wall_line != "": 
					Global.line.emit(wall_line)
				await get_tree().create_timer(1.0).timeout
				if sf_animation_player: 
					sf_animation_player.play("sf")
					await get_tree().create_timer(2.0).timeout
					get_parent().queue_free()
 
				if portal: 
					Global.open_portal.emit(false)
					await get_tree().create_timer(1.5).timeout
					Global.line.emit("Ahhhh!!")
					canv.fade()
					await get_tree().create_timer(2.0).timeout
					main.change_lvl(3)
 
			Global.types.bus:
				if active:
					item_label.text = "end of phase 1"
					await get_tree().create_timer(1.0).timeout
					canv.fade()
					player.cant_move()
					await get_tree().create_timer(1.0).timeout
					main.change_lvl(2)
 
				else:
					item_label.text = "wait for bus to arrive ..."
					player.playback.travel("run")
					player.moving = true
					canv.click_timer = 3.0
					canv.can_click = false
					set_deferred("monitoring", false)
					set_process(true) 
					Global.line.emit("Hey! That’s MY hat!")
					await get_tree().create_timer(2.0).timeout
					set_process(false) 
					if run_character:
						run_character.queue_free()
					set_deferred("monitoring", true)
					active = true

func _process(delta: float) -> void:
	if run_character: 
		run_character.global_position.x -= run_speed

func on_body_exited(body: Node3D):
	if body.is_in_group("player"):
		bodies.erase(body)
		match interactable_type:
			Global.types.item:
				Global.mini_game_close.emit()
			Global.types.door:
				body.current_npc = null
				canv.show_inv(false)
			Global.types.npc:
				body.current_npc = null
				Global.close_line.emit()
 
func on_item_queue(type: int):
	if interactable_type == Global.types.item and type == item_type:
		if click_effect: 
			click_effect.position = cam.unproject_position(global_transform.origin)
			click_effect.restart()
		delay.start()
		await delay.timeout
		queue_free()
 
