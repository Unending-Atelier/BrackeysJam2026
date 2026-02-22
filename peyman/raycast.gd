extends CanvasLayer

var mouse_pos: Vector2
var raycast_result: Dictionary
var target : Node3D = null 
 
var direction: float
var footstep_timer = 0.0
var footstep_interval = 0.4  # seconds between footsteps
 
const ICON = preload("uid://cx6nx07cleowx")

@export var raycast_length := 100
@export var hide := false
@export var inventory: HBoxContainer 
 
var click_timer := 0.15
const ITEM_OPTIONS = preload("uid://doydrewf4v2n")
var inv_items: Array[Button]

@onready var can_click_timer: Timer = $inventory/can_click
@onready var hide_inv: Timer = $hide_inv
@onready var footstep_player: AudioStreamPlayer = $footstep_player
@onready var player: Node3D = get_tree().get_first_node_in_group("player")
@onready var cam: Camera3D = get_tree().get_first_node_in_group("cam") 
@onready var raycast: RayCast3D = get_tree().get_first_node_in_group("ray")
@export var reset: Button 
@export var fade_player: AnimationPlayer 
 
@export var can_click := true:
	set(value):
		can_click = value
		if not can_click:
			can_click_timer.start(click_timer)

func on_can_click_timeout():
	can_click = true
	click_timer = 0.15
 
func _ready() -> void:
	hide_inv.timeout.connect(show_inv.bind(false))
	can_click_timer.timeout.connect(on_can_click_timeout)
 
	inventory.hide()
 
	for i in inventory.get_children():
		if i is Button:
			i.expand_icon = true
			if i.icon == null:
				i.disabled = true
 
			i.pressed.connect(on_button_pressed.bind(i))
			inv_items.append(i)
 
func show_inv(show: bool):
	if show:
		inventory.show()
 
	else:
		inventory.hide()
  
func on_button_pressed(but: Button):
	var option = ITEM_OPTIONS.instantiate()
	but.add_child(option)
	#option.position = but.position 
	can_click = false
 
func on_add_item(item: int):
	match item: 
		0:
			show_inv(true)
			inv_items[item].icon = ICON
			hide_inv.start()

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("click"): 
		await get_tree().create_timer(0.1).timeout
		if not can_click: return 
		if not raycast_result.has("collider"): return 
		var collider = raycast_result["collider"]
		if collider:
			#printt("this collision is: ", collider)
			if collider is Area3D:
				player.playback.travel("walk")
				player.moving = true
 
				if collider.is_in_group("right"):
					player.rig.rotation.y = -330
					direction = -1
				elif collider.is_in_group("left"):
					player.rig.rotation.y = 0
					direction = +1 
  
func _process(delta: float) -> void:
	if hide: return 
 
	mouse_pos = get_viewport().get_mouse_position()
	raycast_result = update_raycast_target()
 
	if player.moving: 
		if direction != 0:
			player.velocity.x = direction * player.speed/2
			player.move_and_slide()
			footstep_timer -= delta
			if footstep_timer <= 0:
				footstep_player.play()
				footstep_timer = footstep_interval
		else:
			footstep_timer = 0  # reset timer when stopped
			player.velocity.x = move_toward(player.velocity.x, 0, player.speed/2)
			player.move_and_slide()
 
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
 
func fade(fade: bool = true, slow: bool = false):
	if slow: fade_player.speed_scale = 0.3
	if fade:
		fade_player.play("fade")
	else:
		fade_player.play("fade_out")

func pop_item(type: int):
	var button: Button = inventory.get_child(type)
	if button:
		button.icon = ICON
		button.disabled = false
