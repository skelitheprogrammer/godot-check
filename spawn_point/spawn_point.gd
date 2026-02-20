extends Marker3D
class_name SpawnPoint

@export var spawn_type : SpawnTypes.Type = SpawnTypes.Type.PLAYER
@export var should_destroy : bool = true

func _ready():
	EventBus.spawns.spawn_requested.emit(spawn_type, global_position)
	if should_destroy : queue_free()
