extends Node3D
 
@onready var canv: CanvasLayer = get_tree().get_first_node_in_group("canvus") 
@onready var player: Node3D = get_tree().get_first_node_in_group("player") 
const PHASE_1 = preload("uid://bv84eg0km1v5c")
const PHASE_2 = preload("uid://d4cthlhaihdcp")
var current_phase : Node3D

func _ready() -> void:
	change_lvl(1)

func change_lvl(type: int):
	if current_phase:
		current_phase.queue_free()
 
	var cur_phase: Node
	match type: 
		1: cur_phase = PHASE_1.instantiate()
		2: cur_phase = PHASE_2.instantiate()
		3:
			pass
		4:
			pass

	if cur_phase:
		player.global_position = Vector3.ZERO
		canv.fade(false)
		add_child(cur_phase)
		current_phase = cur_phase
