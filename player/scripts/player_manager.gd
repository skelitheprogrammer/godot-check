extends Node

var player_scene : PackedScene = preload("res://player/player.tscn")
var player_data : PlayerConfig = preload("res://player/configs/player_config.tres")
@onready var world_container: Node = get_node("/root/Main/WorldContainer")
func _ready():
	EventBus.spawns.spawn_requested.connect(_on_spawn_requested)
	
func _on_spawn_requested(type : SpawnTypes.Type, pos : Vector3):
	if type != SpawnTypes.Type.PLAYER: return
	
	var player = player_scene.instantiate() as PlayerRoot
	world_container.add_child.call_deferred(player)
	player.set_deferred("global_position", pos)
	player.setup(player_data)
