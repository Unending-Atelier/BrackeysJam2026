extends Button
 
const MINI_GAME = preload("uid://dykenir4e746q")
var mini_game: Control 
@onready var parent: Node = get_parent()
var win_times: int
var lose_times: int
 
@onready var result: Label = $VBoxContainer/result
@onready var message: Label = $VBoxContainer/message

func _ready() -> void:
	pressed.connect(on_ready_pressed)
	on_ready_pressed()
 
func on_ready_pressed():
	if mini_game:
		mini_game.finished = true
		mini_game.queue_free()
	mini_game = MINI_GAME.instantiate()
	parent.add_child.call_deferred(mini_game)
	mini_game.lvl_finish.connect(on_lvl_finish)
 
func on_lvl_finish(win: bool, _message: String):
	print("sd")
	if win:
		win_times += 1
	else:
		lose_times += 1
	result.text = str(win_times) + "_" + str(lose_times)
	message.text = _message
	await get_tree().create_timer(2.0).timeout
	message.text = ""
