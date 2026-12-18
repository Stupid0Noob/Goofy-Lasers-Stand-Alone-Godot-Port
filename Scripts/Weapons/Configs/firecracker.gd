extends Path3D

@export_group("Config")
@export var damage := 0.0
@export var damage_scale := 0.0
@export var cooldown := 0.0
@export var speed := 0.0
@export var bounces := 0
@export var gravity := 0.0
@export var bounce_height := 0.0
@export var points: Array

func _process(_delta: float) -> void:
	if not points:
		for point in get_children():
			if point.get_class() == "RayCast3D":
				if point.is_colliding():
					points.push_back(point.get_collision_point())
