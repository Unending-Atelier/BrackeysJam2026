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

func cant_move():
	playback.travel("idle")
	moving = false 
 
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("right"):
		cant_move()

#func _physics_process(delta: float) -> void:
	##var raw_input := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	##var direction = (transform.basis * Vector3(0, raw_input.y, -raw_input.x)).normalized()
##
	##if direction != Vector3.ZERO:
		##velocity.x = direction.x * speed
		##velocity.z = direction.z * speed
	##else:
		##velocity.x = move_toward(velocity.x, 0, speed)
		##velocity.z = move_toward(velocity.z, 0, speed)
##
	###if is_on_floor():
		###velocity.y = 0
		###if Input.is_action_just_pressed("jump"):
			###velocity.y = sqrt(2 * gravity * jump_height)
	#if fall:
		#position.y -= gravity * delta
	##move_and_slide()
