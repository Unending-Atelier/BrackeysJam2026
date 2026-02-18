extends CharacterBody3D

@export var speed = 10
@export var jump_height := 2.0
@export var gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))
var target_velocity = Vector3.ZERO

@onready var right: Area3D = $right
@onready var left: Area3D = $left
@onready var vicinity: Area3D = $vicinity

var left_bodies: Array[Node3D]
var right_bodies: Array[Node3D]
@onready var animation_tree: AnimationTree = $AnimationTree 
@onready var playback: AnimationNodeStateMachinePlayback = animation_tree["parameters/playback"]
@export var rig: Node3D 
var moving := false 

func _ready() -> void:
	vicinity.body_entered.connect(on_vicinity_body_entered)
	left.body_entered.connect(on_left_body_entered)
	left.body_exited.connect(func(body: Node3D): left_bodies.erase(body))
	right.body_entered.connect(on_right_body_entered)
	right.body_exited.connect(func(body: Node3D): right_bodies.erase(body))
 
func on_vicinity_body_entered(body: Node3D):
	if not body == self:
		playback.travel("idle")
		moving = false 

func on_left_body_entered(body: Node3D):
	if not body == self and not left_bodies.has(body): 
		left_bodies.append(body)
 
func on_right_body_entered(body: Node3D):
	if not body == self and not right_bodies.has(body): 
		right_bodies.append(body)
 
func _physics_process(delta: float) -> void:
	var raw_input := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var direction = (transform.basis * Vector3(0, raw_input.y, -raw_input.x)).normalized()

	if direction != Vector3.ZERO:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	if is_on_floor():
		velocity.y = 0
		if Input.is_action_just_pressed("jump"):
			velocity.y = sqrt(2 * gravity * jump_height)
	else:
		velocity.y -= 2 *gravity * delta

	move_and_slide()
