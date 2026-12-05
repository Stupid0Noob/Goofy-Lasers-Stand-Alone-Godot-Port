extends Node

@onready var player: CharacterBody3D = %Player

func _on_area_3d_body_shape_entered(_u, _n, _us, _ed, hello) -> void:
	player.velocity += get_node(hello).global_basis.y * 100
	player.move_and_slide()
