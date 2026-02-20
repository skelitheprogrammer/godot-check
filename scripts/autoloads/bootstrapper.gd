extends Node

func _ready():
	EventBus.levels.request_load_level.emit(get_initial_level_path())
	
func get_initial_level_path() -> String:
	return "res://levels/level.tscn"	
