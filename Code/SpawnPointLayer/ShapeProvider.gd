class_name ShapeProvider extends SpawnpointProvider

@export var shape  : Shape3D

func get_pos() -> Vector3:
	return _calculate_shape()

func _calculate_shape() -> Vector3:
	return Vector3(0,0,0)
