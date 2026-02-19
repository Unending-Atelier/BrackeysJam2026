extends Area3D
 
func _ready() -> void:
	body_entered.connect(on_body_entered)
 
func on_body_entered(body: Node3D):
	if body.is_in_group("player"):
		body.cant_move()
