extends Node

@export var level_source : LevelSource 

func _ready():
	LevelManager.load_level(level_source, $WorldContainer)
