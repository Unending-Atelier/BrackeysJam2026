extends Node3D

@export var phase_type: int
@onready var canv: CanvasLayer = get_tree().get_first_node_in_group("canvus") 

func _ready() -> void:
	canv.fade(false)
	Global.delete_phase.connect(func(type: int): if type == phase_type: queue_free())
