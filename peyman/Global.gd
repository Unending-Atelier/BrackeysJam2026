extends Node
 
signal mini_game_open(type: Area3D)
signal mini_game_close()
signal open_portal(change_lvl: bool)
signal line(line: String, effect_type: int, effect_pos: Vector2, time: float) 
signal close_line

@onready var main: Node3D = get_tree().get_first_node_in_group("main") 
@onready var end: ColorRect = get_tree().get_first_node_in_group("end") 

var used_item : int:
	set(value):
		used_item = value
		if used_item >= 3:
			open_portal.emit(true)
			line.emit("Well done! Here ya go. Have fun stealing hats or whatever it is you do there.")
			await get_tree().create_timer(2.0).timeout
			main.change_lvl(4)
			await get_tree().create_timer(8.0).timeout
			end.show()

enum types {npc, item, wall, door, bus}
