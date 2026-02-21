extends CharacterBody3D
class_name Player

@export var speed = 10
@export var jump_height := 2.0
@export var gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))
@export var rig: Node3D 

var target_velocity = Vector3.ZERO
var current_npc: Node3D = null
var moving := false 
var fall := false

@onready var right: Area3D = $right
@onready var left: Area3D = $left
@onready var animation_tree: AnimationTree = $AnimationTree 
@onready var playback: AnimationNodeStateMachinePlayback = animation_tree["parameters/playback"]
@onready var arm: SpringArm3D = $SpringArm3D
@onready var surface: MeshInstance3D = $placeholder_character/Armature_006/Skeleton3D/Alpha_Surface_006
@onready var wind_player: AudioStreamPlayer3D = $wind_player
@onready var npc_player: AudioStreamPlayer3D = $npc_player

func cant_move():
	playback.travel("idle")
	moving = false 
 
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("right"):
		cant_move()

 
