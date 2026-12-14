extends Node3D

func _ready() -> void:
	for rigid_body: RigidBody3D in get_children():
		rigid_body.linear_velocity = Vector3(randf_range(-10, 10), randf_range(0, 10), randf_range(-10, 10))
