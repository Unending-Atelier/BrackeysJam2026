extends Area3D
class_name interactable
 
enum types {npc, item}
@export var interactable_type: types
@export var item_type: int

func _ready() -> void:
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)
	Global.item_queue.connect(on_item_queue)
 
func on_body_entered(body: Node3D):
	if body.is_in_group("player"):
		body.cant_move()
		if interactable_type == types.item:
			Global.mini_game_open.emit(item_type)
 
func on_body_exited(body: Node3D):
	if body.is_in_group("player"):
		if interactable_type == types.item:
			Global.mini_game_close.emit()

func on_item_queue(type: int):
	if interactable_type == types.item and type == item_type:
		queue_free()
 
