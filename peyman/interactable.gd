extends Area3D
class_name interactable
 
enum types {npc, item, wall, door}
@export var interactable_type: types
@export var item_type: int
@export var item_label: Label3D 
@export var click_effect: CPUParticles2D 

@onready var cam: Camera3D = get_tree().get_first_node_in_group("cam") 
@onready var canv: CanvasLayer = get_tree().get_first_node_in_group("canvus") 
@onready var delay: Timer = $delay
@export var animation_player: AnimationPlayer 

func _ready() -> void:
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)
	Global.item_queue.connect(on_item_queue)
	if interactable_type == types.item:
		item_label.text = "item"
		item_label.show()
 
func on_body_entered(body: Node3D):
	if body.is_in_group("player"):
		body.cant_move()
		match interactable_type:
			types.item:
				Global.mini_game_open.emit(item_type)
			types.door:
				body.current_npc = self
				canv.show_inv(true)
			types.npc:
				body.current_npc = self
				canv.show_inv(true)
			types.wall:
				await get_tree().create_timer(1.0).timeout
				if animation_player: 
					animation_player.play("sf")
					await get_tree().create_timer(2.0).timeout
					get_parent().queue_free()
 
func on_body_exited(body: Node3D):
	if body.is_in_group("player"):
		match interactable_type:
			types.item:
				Global.mini_game_close.emit()
			types.door:
				body.current_npc = null
				canv.show_inv(false)
			types.npc:
				body.current_npc = null
				canv.show_inv(false)

func on_item_queue(type: int):
	if interactable_type == types.item and type == item_type:
		if click_effect: 
			click_effect.position = cam.unproject_position(global_transform.origin)
			click_effect.restart()
		delay.start()
		await delay.timeout
		queue_free()
 
