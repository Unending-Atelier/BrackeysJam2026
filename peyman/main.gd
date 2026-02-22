extends Node3D
 
@onready var canv: CanvasLayer = get_tree().get_first_node_in_group("canvus") 
@onready var player: Node3D = get_tree().get_first_node_in_group("player") 
@export var PHASE_1: PackedScene
@export var PHASE_2: PackedScene
@export var PHASE_3: PackedScene
@export var PHASE_4: PackedScene
@export var PHASE_1_music : AudioStream
@export var PHASE_2_music : AudioStream
@export var PHASE_3_music : AudioStream
@export var PHASE_4_music : AudioStream
var current_phase : Node3D
@export var NEW_STANDARD_MATERIAL_3D: StandardMaterial3D
@export var WIND_SOUND_HIGH_LOOP : AudioStream
 
func _ready() -> void:
	change_lvl(1)

func change_lvl(type: int):
	if current_phase:
		current_phase.queue_free()
 
	var cur_phase: Node
	match type: 
		1: 
			canv.pop_item(0)
			cur_phase = PHASE_1.instantiate()
			Music.play_track(PHASE_1_music, 0.5)

		2: 
			cur_phase = PHASE_2.instantiate()
			Music.play_track(PHASE_2_music, 0.3)
 
		3:
			player.surface.set_surface_override_material(0, NEW_STANDARD_MATERIAL_3D)
			cur_phase = PHASE_3.instantiate()
			Music.play_track(PHASE_3_music, 0.4)
			canv.pop_item(2)
			canv.pop_item(3)
			Global.line.emit("What the–? …What is this place?")
 
		4:
			canv.show_inv(false)
			player.surface.set_surface_override_material(0, null)
			cur_phase = PHASE_4.instantiate()
			Music.play_track(PHASE_4_music, 0.3)
 
	canv.fade(false)
	add_child(cur_phase)
	current_phase = cur_phase
	player.wind_player.play()
	player.cant_move()
	player.global_position = Vector3.ZERO
