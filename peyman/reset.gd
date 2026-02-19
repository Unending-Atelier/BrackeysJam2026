extends Button
 
const MINI_GAME = preload("uid://dykenir4e746q")
var mini_game: Control 
@onready var parent: Node = get_parent()
var win_times: int
var lose_times: int
var _item : int 
 
func _ready() -> void:
	pressed.connect(on_ready_pressed)
	Global.mini_game_open.connect(on_mini_game_open)
	Global.mini_game_close.connect(close)
 
func on_mini_game_open(item: int):
	_item = item
	show() 
	win_times = 0
	lose_times = 0
	on_ready_pressed()
 
func close(time: float = 0.1):
	hide()
	await get_tree().create_timer(time).timeout
	if mini_game: mini_game.hide()

func on_ready_pressed():
	if mini_game:
		mini_game.finished = true
		mini_game.queue_free()
	mini_game = MINI_GAME.instantiate()
	parent.add_child.call_deferred(mini_game)
	mini_game.lvl_finish.connect(on_lvl_finish)
 
func on_lvl_finish(win: bool, _message: String):
	if win:
		Global.item_queue.emit(_item)
		parent.on_add_item(_item)
		close(4.0)
 
