extends ColorRect
 
@export var _speaker : Label
@export var _dialouge : RichTextLabel 
@export var close_timer: Timer 
@export var dialogue_effect: CPUParticles2D 
@export var npc_talking_effect: CPUParticles2D 

@onready var player: Node3D = get_tree().get_first_node_in_group("player")
@onready var cam: Camera3D = get_tree().get_first_node_in_group("cam") 
@onready var phone_type: AudioStreamPlayer = $phone_type
 
var _typing_time : float
var _lines 
var _current_line : int 
var _speaker_name : String 

signal finished
signal finished_typing
signal selected(choice : int)

func _ready() -> void:
	Global.line.connect(display_line)
	Global.close_line.connect(close)
	close_timer.timeout.connect(close)
	visible = false
 
func open() -> void:
	visible = true
 
func close() -> void:
	visible = false
	npc_talking_effect.hide()

func display_line(line, effect_type: int = 1, world_position: Vector3 = player.global_position, time: float = 2.0) -> Signal:
	if effect_type == 1:
		dialogue_effect.restart()
	else:
		npc_talking_effect.show()
		npc_talking_effect.position = cam.unproject_position(world_position + Vector3(-0.2, 1.5, 0))
	_lines = [line]
	_current_line = 0
	_speaker_name = ""
	open()
	close_timer.start(time)

	_next_line()
	return finished 
 
func _next_line() -> void:
	# Speaker styling
	_speaker.visible = (_speaker_name != "") 
	_speaker.text = "[b][color=#ffd166]" + _speaker_name + "[/color][/b]"
	
	# Dialogue styling (centered, soft white, larger font)
	var styled_text = "[center][color=#f8f8f2][font_size=22]" + _lines[_current_line] + "[/font_size][/color][/center]"
	
	_dialouge.text = styled_text
	_dialouge.visible_characters = 0
	
	_typing_time = 0
	
	while _dialouge.visible_characters < _dialouge.get_total_character_count():
		_typing_time += get_process_delta_time()
		@warning_ignore("narrowing_conversion")
		_dialouge.visible_characters = 90 * _typing_time
		
		if not phone_type.playing:
			phone_type.pitch_scale = randf_range(0.95, 1.05) # add variation
			phone_type.play()
 
		await get_tree().process_frame
		
	phone_type.stop()
 
	finished_typing.emit() 
