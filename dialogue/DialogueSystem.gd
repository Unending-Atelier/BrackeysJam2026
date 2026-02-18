extends CanvasLayer

@export_file("*.json") var jsonsrc
@onready var name_label = $BG/Name
@onready var text_label = $BG/Text
var scene_script : Dictionary
var current_block : Dictionary


func _ready() -> void:
	get_json(jsonsrc)
	load_block(current_block)

func get_json(src: String):
	var jsontext = FileAccess.get_file_as_string(src)
	scene_script = JSON.parse_string(jsontext)
	current_block = scene_script["start"]

func load_block(block : Dictionary):
	if block.has("text"): text_label.text = block["text"]
	if block.has("name"): name_label.text = block["name"]
	pass
