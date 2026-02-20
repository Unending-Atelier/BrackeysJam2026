extends Area3D

var body_fall: Array[Node3D]
@onready var player: Node3D = get_tree().get_first_node_in_group("player")
@onready var canv: CanvasLayer = get_tree().get_first_node_in_group("canvus")
@onready var main: Node3D = get_tree().get_first_node_in_group("main") 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process(false)
	hide()
	Global.open_portal.connect(on_portal_open)
	body_entered.connect(on_body_enetered)
  
func on_body_enetered(body: Node3D):
	if body is CharacterBody3D:
		body_fall.append(body)

func on_portal_open(change_level: bool = false):
	player.cant_move()
	global_position = player.global_position
	show()
	await get_tree().create_timer(0.4).timeout
	set_deferred("monitoring", true)
	set_process(true)
	await get_tree().create_timer(0.2).timeout
	canv.fade()
	await get_tree().create_timer(1.0).timeout
	if change_level:
		main.change_lvl(1)
	queue_free()
 
func _process(delta: float) -> void:
	for body in body_fall:
		if body:
			body.position.y -= gravity * delta
 
