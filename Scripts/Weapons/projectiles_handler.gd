extends Node

func _process(delta: float) -> void:
	for projectile_path in get_children():
		if not projectile_path.get_class() == "MultiplayerSpawner":
			var projectile: PathFollow3D = projectile_path.get_node("PathFollow3D")
			var raycast: RayCast3D = projectile.get_node("WallDetection")

			if projectile.progress_ratio == 0.0:
				for point in projectile_path.get_children():
					if point.get_class() == "RayCast3D":
						if point.is_colliding():
							var position_y: Vector3 = Vector3(projectile_path.curve.get_point_position(int(point.name)).x, projectile_path.to_local(point.get_collision_point()).y, projectile_path.curve.get_point_position(int(point.name)).z)
							projectile_path.curve.set_point_position(int(point.name), position_y)

			projectile.progress_ratio = move_toward(projectile.progress_ratio, 1.0, projectile_path.speed * delta)

			if raycast.get_collision_point():
				projectile_path.queue_free()

			if projectile.progress_ratio == 1.0:
				if projectile_path.get("metadata/bounce") == projectile_path.bounces:
					projectile_path.queue_free()

				if is_equal_approx(projectile_path.global_position.y, raycast.get_collision_point().y + 0.5):
					projectile_path.set("metadata/is_on_ground", true)
					projectile_path.set("metadata/bounce", projectile_path.get("metadata/bounce") + 1)
				elif projectile_path.global_position.y > raycast.get_collision_point().y + (projectile_path.bounce_height - 0.2):
					projectile_path.set("metadata/is_on_ground", false)

				if projectile_path.get("metadata/is_on_ground"):
					projectile_path.global_position.y = move_toward(projectile_path.global_position.y, raycast.get_collision_point().y + projectile_path.bounce_height, projectile_path.gravity * delta)
				else:
					projectile_path.global_position.y = move_toward(projectile_path.global_position.y, raycast.get_collision_point().y + 0.5, projectile_path.gravity * delta)
