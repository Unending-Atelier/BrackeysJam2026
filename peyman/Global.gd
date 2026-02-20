extends Node
 
signal mini_game_open(type: int)
signal mini_game_close()
signal item_queue(type: int)
signal delete_phase(type: int)
 
enum types {npc, item, wall, door, bus}
