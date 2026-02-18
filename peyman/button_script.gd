extends Button

var done := false

const CHARACTER_BODY_2D = preload("uid://fin114ge735d")
 
func _ready() -> void:
	var body_instance = CHARACTER_BODY_2D.instantiate()
	add_child(body_instance)
	body_instance.position = Vector2(35, 35)
