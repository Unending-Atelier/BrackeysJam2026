extends Button
 
const MINI_GAME = preload("uid://dykenir4e746q")
var mini_game: Control 
@onready var parent: Node = get_parent()
var win_times: int
var lose_times: int
@onready var label: Label = $Label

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
 
func on_lvl_finish(win: bool):
	print("sd")
	if win:
		win_times += 1
	else:
		lose_times += 1
	label.text = str(win_times) + "_" + str(lose_times) 
