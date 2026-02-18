# Reference: https://www.youtube.com/watch?v=fDluokY4Qr8
extends CharacterBody3D


@export var SPEED = 5.0
@onready var cam: Camera3D = $Player/Camera3D

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click_move"):
		pass
		
func move_to_mouse() -> void:
	var mous_pos: Vector2 = get_viewport().get_mouse_position()
	var from: Vector3
