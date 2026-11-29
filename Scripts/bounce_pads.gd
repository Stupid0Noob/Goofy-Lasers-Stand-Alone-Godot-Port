extends Node

@onready var player: CharacterBody3D = %Player

func _on_area_3d_body_shape_entered(_u, _n, _us, _ed) -> void:
	player.velocity.y += 100.0
	player.move_and_slide()
