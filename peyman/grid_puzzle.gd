extends GridContainer

@export var label: Label
@export var areas: Node 
@export var can_click := true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		if child is Button:
			child.pressed.connect(on_button_pressed.bind(child))
 
	await get_tree().create_timer(0.1).timeout
	for area in areas.get_children():
		if area is Area2D:
			area.body_exited.connect(on_area_body_exited.bind(area))
			area.two_green.connect(on_two_green)
 
const ICON = preload("uid://duni1mvsvffsl")
var finished := false 
 
func on_area_body_exited(body: Node2D, area: Area2D):
	if body.get_parent().red:
		area.num_red += 1
 
	else:
		if not finished: 
			label.text = "enemy turn ..."
			area.num_green += 1
			await get_tree().create_timer(0.1).timeout
			if red_found: return 
			match area.num_green: 
				3:
					label.text = "you win"
					finished = true
 
				1:
					await get_tree().create_timer(randf_range(0.3, 0.4)).timeout
					if not red_found: 
						var non_done = area.get_not_done()
						print(non_done)
						on_button_pressed(non_done, true)
						red_found = true
						can_click = true

var red_found := false 
func on_button_pressed(child: Button, red: bool = false):
	if finished or not child: return
	if red: 
		child.modulate = Color.RED
		child.red = true
		child.done = true
 
	if not can_click: 
		print("returned")
		return 
 
	child.icon = ICON
	child.done = true 
  
	var body: CharacterBody2D = child.get_child(0) if child.get_child_count() != 0 else null
	if body: 
		body.queue_free()
		if not red: 
			can_click = false
			red_found = false 
 
func on_two_green(area: Area2D):
	red_found = true
	await get_tree().create_timer(0.5).timeout
	var non_done = area.get_not_done()
	on_button_pressed(non_done, true)
	can_click = true
