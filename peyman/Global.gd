extends Node
 
signal mini_game_open(type: Area3D)
signal mini_game_close()
signal open_portal
 
var used_item : int:
	set(value):
		used_item = value
		if used_item >= 4:
			open_portal.emit()

enum types {npc, item, wall, door, bus}
