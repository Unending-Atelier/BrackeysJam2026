extends GridContainer

@export var label: Label
@export var areas: Node2D 
@export var reset: Button 

@export var can_click := true
var red_found := false 
var finished := false 
 
const CHARACTER_BODY_2D = preload("uid://fin114ge735d")
const NEW_PLACEHOLDER_TEXTURE_2D = preload("uid://g6o7jfqy7gib")
const ICON = preload("uid://duni1mvsvffsl")
var area_array : Array[Area2D] 

func _ready() -> void:
	reset.pressed.connect(on_reset_pressed)
	for child in get_children():
		if child is Button:
			child.pressed.connect(on_button_pressed.bind(child))
 
	await get_tree().create_timer(0.1).timeout
	for area in areas.get_children():
		if area is Area2D:
			area.body_exited.connect(on_area_body_exited.bind(area))
 
func on_area_body_exited(body: Node2D, _area: Area2D):
	area_array.append(_area)
	if body.get_parent().red:
		_area.num_red += 1
		if _area.num_red == 3:
			label.text = "you lose"
			finished = true
 
	else:
		if not finished: 
			label.text = "  "
			_area.num_green += 1
			if _area.num_green == 3:
				label.text = "you win"
				finished = true
 
			await get_tree().create_timer(randf_range(0.1, 0.2)).timeout 
			for area in area_array:
				if not red_found and area.num_green == 2 and area.num_red == 0:
					var non_done = area.get_not_done()
					if non_done:
						red_found = true
						area_array.clear()
						on_button_pressed(non_done, true)
						can_click = true
 
			if red_found: return 
			for area in area_array: 
				if not red_found and area.num_green == 1:
					var non_done = area.get_not_done()
					if non_done:
						red_found = true
						area_array.clear()
						on_button_pressed(non_done, true)
						can_click = true
 
			if red_found: return 
			for area in area_array:  
				if not red_found and area.num_green == 0:  
					var non_done = area.get_not_done()
					if non_done:
						red_found = true
						area_array.clear()
						on_button_pressed(non_done, true)
						can_click = true
  
func on_button_pressed(child: Button, red: bool = false):
	if finished or not child: return
 
	child.icon = ICON
	if red: 
		child.modulate = Color.RED
		child.red = true
		child.done = true
 
	if not can_click: 
		print("returned")
		return 
 
	child.done = true 
  
	var body: CharacterBody2D = child.get_child(0) if child.get_child_count() != 0 else null
	if body: 
		body.queue_free()
	if not red:
		red_found = false 
 
func on_reset_pressed():
	can_click = true
	red_found = false 
	finished = false 
	for area in areas.get_children():
		if area is Area2D:
			area.num_green = 0 
			area.num_red = 0
			for button in area.bodies:
				if button is Button:
					button.icon = NEW_PLACEHOLDER_TEXTURE_2D
					button.done = false
					button.red = false
					button.modulate = Color.WHITE
				if button.get_child_count() == 0:
					var body_instance = CHARACTER_BODY_2D.instantiate()
					button.add_child(body_instance)
					body_instance.position = Vector2(35, 35)
 
 
