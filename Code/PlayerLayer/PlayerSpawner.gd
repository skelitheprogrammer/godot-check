extends Node
class_name PlayerSpawner

@export var player_scene : PackedScene
@export var world_container : Node
var player_instance : Node

func _ready():
	LevelManager.level_loaded.connect(_spawn_player)

func _spawn_player(level_instance : Node):
	if player_instance:
		return
		
	player_instance = player_scene.instantiate()
	world_container.add_child(player_instance)
	player_instance.global_position = get_tree().get_nodes_in_group("player_spawnpoints")[0].global_position
