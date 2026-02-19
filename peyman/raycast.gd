extends CanvasLayer

var mouse_pos: Vector2
var raycast_result: Dictionary
var target : Node3D = null 
 
@export var raycast_length := 5
@export var hide := false
@export var ray: Button  

@onready var move_to_timer: Timer = $move_to_timer
@onready var player: Node3D = get_tree().get_first_node_in_group("player")
@onready var cam: Camera3D = get_tree().get_first_node_in_group("cam") 
@onready var raycast: RayCast3D = get_tree().get_first_node_in_group("ray")
var direction: float
 
func update_raycast_target() -> Dictionary:
	var ray_origin: Vector3 = cam.project_ray_origin(mouse_pos)
	var ray_dir: Vector3 = cam.project_ray_normal(mouse_pos).normalized()
	raycast.global_position = ray_origin
	raycast.target_position = raycast.to_local(ray_origin + ray_dir * raycast_length)
	raycast.force_raycast_update()
	if raycast.is_colliding():
		return {
			"collider": raycast.get_collider(),
			"col_point": raycast.get_collision_point()
		}
	return {}
 
func _ready() -> void:
	ray.pressed.connect(on_button_pressed)
	ray.visible = !hide
 
func on_button_pressed():
	if raycast_result.has("collider"): 
		var collider = raycast_result["collider"]
		if collider:
			#printt("this collision is: ", collider)
			if collider is Area3D:
				player.playback.travel("walk")
				player.rig.look_at(raycast_result["col_point"], Vector3.UP, true)
				player.rig.rotation.x = 0
				player.rig.rotation.z = 0
				player.moving = true
 
				if collider.is_in_group("right"):
					direction = -1
				elif collider.is_in_group("left"):
					direction = +1 
  
func _process(delta: float) -> void:
	if hide: return 
 
	mouse_pos = get_viewport().get_mouse_position()
	raycast_result = update_raycast_target()
	#printt("raycast_result: ", raycast_result)
	if raycast_result.has("collider"): 
		ray.show()
		ray.position = mouse_pos - Vector2(67, 67)
	else:
		ray.hide()
 
	if player.moving: 
		if direction != 0:
			player.velocity.x = direction * player.speed/2
			player.move_and_slide()
		else:
			player.velocity.x = move_toward(player.velocity.x, 0, player.speed/2)
			player.move_and_slide()
 
