extends CanvasLayer

@export_file("*.json") var jsonsrc
@onready var char_text = $BG/Text
@onready var char_nane = $BG/Name

var scene_script : Dictionary
var current_block : Dictionary
var next_block : Dictionary

func _ready() -> void:
	get_json(jsonsrc)
	load_block(current_block)

func get_json(src: String):
	var jsontext = FileAccess.get_file_as_string(src)
	scene_script = JSON.parse_string(jsontext)
	current_block = scene_script["start"]

func load_block(block : Dictionary):
	if block.has("text"): char_text.text = block["text"]
	if block.has("name"): char_nane.text = block["name"]
	
	if block.has("next"):
		var key = block["next"]
		next_block = scene_script[key]

func next():
	current_block = next_block
	load_block(current_block)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		next()
