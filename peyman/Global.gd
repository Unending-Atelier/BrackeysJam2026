extends Node
 
signal mini_game_open(type: Area3D)
signal mini_game_close()
signal open_portal(change_lvl: bool)
signal line(line: String, effect_type: int, effect_pos: Vector2, time: float) 
signal close_line

var used_item : int:
	set(value):
		used_item = value
		if used_item >= 3:
			open_portal.emit(true)
			line.emit("Well done! Here ya go. Have fun stealing hats or whatever it is you do there.")

enum types {npc, item, wall, door, bus}
