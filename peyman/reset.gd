extends Button
 
const MINI_GAME = preload("uid://dykenir4e746q")
var mini_game: Control 
@onready var parent: HBoxContainer = get_parent()
@onready var canvus: CanvasLayer = parent.get_parent()
@onready var reset_player: AudioStreamPlayer = $reset_player
@onready var win_player: AudioStreamPlayer = $win_player
@onready var lose_player: AudioStreamPlayer = $lose_player
 
var win_times: int
var lose_times: int
var _interactable : Area3D 
@export var close_button: Button
 
func _ready() -> void:
	parent.hide()
	pressed.connect(on_ready_pressed)
	close_button.pressed.connect(close)
	Global.mini_game_open.connect(on_mini_game_open)
	Global.mini_game_close.connect(close)
 
func on_mini_game_open(item: Area3D):
	canvus.click_timer = INF
	canvus.can_click = false
	_interactable = item
	parent.show() 
	win_times = 0
	lose_times = 0
	on_ready_pressed()
 
func close(time: float = 0.1):
	canvus.click_timer = 0.15
	canvus.can_click = false
	parent.hide()
	await get_tree().create_timer(time).timeout
	if mini_game: mini_game.hide()

func on_ready_pressed():
	reset_player.play()
	if mini_game:
		mini_game.finished = true
		mini_game.queue_free()
	mini_game = MINI_GAME.instantiate()
	canvus.add_child.call_deferred(mini_game)
	mini_game.lvl_finish.connect(on_lvl_finish)
 
var p_solved: int:
	set(value):
		p_solved = value
		if p_solved >= 2:
			canvus.show_inv(true)

func on_lvl_finish(win: bool, _message: String):
	if win:
		win_player.play()
		p_solved += 1
		if _interactable:
			_interactable.set_deferred("monitoring", false)
		close(2.0)
		if _interactable: 
			_interactable.get_parent().queue_free()
	else:
		lose_player.play()

 
