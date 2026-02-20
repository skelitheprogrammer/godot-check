extends CharacterBody3D
class_name PlayerRoot

func setup(player_data : PlayerConfig):
	if player_data.model: $ModelContainer.set_model(player_data.model)
