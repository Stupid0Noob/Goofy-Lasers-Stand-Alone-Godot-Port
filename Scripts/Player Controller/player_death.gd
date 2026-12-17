extends Node3D

func _ready() -> void:
	for rigid_body in get_children():
		if rigid_body.get_class() == "RigidBody3D":
			rigid_body.linear_velocity = Vector3(randf_range(-10, 10), randf_range(0, 10), randf_range(-10, 10))
