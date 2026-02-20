extends Node3D
class_name ModelContainer

var current_model : Node3D

func set_model(model : PackedScene):
	if !model:
		print_debug("model has not been set up")
		return
	
	if current_model:
		current_model.queue_free()
		current_model = null
		
	current_model = model.instantiate()
	add_child.call_deferred(current_model)
