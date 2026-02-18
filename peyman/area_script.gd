extends Area2D

var bodies: Array[Button]
 
var num_green := 0 
var num_red := 0
@onready var color_rect: ColorRect = find_child("ColorRect") 
 
func _ready() -> void:
	body_entered.connect(on_body_entered)
	color_rect.hide()
 
func on_body_entered(body: Node2D):
	var button := body.get_parent()
	if button and button not in bodies:
		bodies.append(button)
 
func get_two_green() -> int:
	var count := 0
	for button in bodies:
		if not button.red:
			count += 1
	return count
 
func get_not_done() -> Button:
	for button in bodies:
		if not button.done:
			return button
	return null
