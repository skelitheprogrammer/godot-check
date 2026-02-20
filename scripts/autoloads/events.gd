extends Node

var spawns = SpawnEvents.new()
var levels = LevelEvents.new()

class SpawnEvents:
	signal spawn_requested(spawn_type : SpawnTypes.Type, position : Vector3)

class LevelEvents:
	signal request_load_level(level : String)
