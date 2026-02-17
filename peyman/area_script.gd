extends Area2D

var bodies: Array[Button]
signal two_green(area: Area2D) 
var num_green := 0:
	set(value):
		num_green = value
		if num_green == 2 and num_red == 0:
			two_green.emit(self)
 
var num_red := 0
var en_team := false
 
func _ready() -> void:
	body_entered.connect(on_area_body_entered)
 
func on_area_body_entered(body: Node2D):
	bodies.append(body.get_parent())
 
func get_two_green() -> int:
	var i :int = 0
	for button in bodies:
		if not button.red:
			i += 1
	return i
 
func get_not_done() -> Button:
	var but: Button
	for button in bodies:
		if not button.done:
			but = button
 
	return but
