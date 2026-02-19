extends HBoxContainer

@onready var canvus: CanvasLayer = get_tree().get_first_node_in_group("canvus")
@onready var player: Node3D = get_tree().get_first_node_in_group("player") 
@onready var parent: Button = get_parent()
@onready var give: Button = $give
 
func _ready() -> void:
	give.pressed.connect(on_give_pressed)
 
func on_give_pressed():
	canvus.can_click = false
	queue_free()
	if player.current_npc:
		parent.icon = null
		parent.disabled = true
 
