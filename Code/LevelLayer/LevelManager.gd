extends Node

signal level_loaded(level_instance: Node)

func load_level(source: LevelSource, container : Node) -> void:
	
	var packed_scene = source.get_level()
	var level_instance = packed_scene.instantiate()
	
	container.add_child(level_instance)
	
	level_loaded.emit(level_instance)
