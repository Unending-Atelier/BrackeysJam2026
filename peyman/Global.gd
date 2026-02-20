extends Node
 
signal mini_game_open(type: Area3D)
signal mini_game_close()
signal open_portal(change_lvl: bool)
 
var used_item : int:
	set(value):
		used_item = value
		if used_item >= 4:
			open_portal.emit(true)

enum types {npc, item, wall, door, bus}
