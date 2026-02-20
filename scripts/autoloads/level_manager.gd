extends Node

var current_level: Node = null
@onready var world_container: Node = get_node("/root/Main/WorldContainer")

func _ready():
	EventBus.levels.request_load_level.connect(_on_level_load_request)

func _on_level_load_request(path : String):
	load_level(path)
	
func load_level(level_path: String, make_current: bool = true):
	if !world_container:
		print_debug("World container not found!")
		return

	if current_level:
		current_level.queue_free()

	var level_scene = load(level_path)
	var level_instance = level_scene.instantiate()
	world_container.add_child.call_deferred(level_instance)
	current_level = level_instance
