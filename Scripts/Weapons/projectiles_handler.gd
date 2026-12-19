extends Node

func _process(delta: float) -> void:
	for projectile_path in get_children():
		if not projectile_path.get_class() == "MultiplayerSpawner":
			var projectile: PathFollow3D = projectile_path.get_node("PathFollow3D")
			var raycast: ShapeCast3D = projectile.get_node("WallDetection")

			for point in projectile_path.points:
				var index: int = projectile_path.points.find(point) + 1
				var position_y: Vector3 = Vector3(projectile_path.curve.get_point_position(index).x, projectile_path.to_local(point).y + 0.5, projectile_path.curve.get_point_position(index).z)
				projectile_path.curve.set_point_position(index, position_y)

			projectile.progress_ratio = move_toward(projectile.progress_ratio, 1.0, projectile_path.speed * delta)

			if raycast.is_colliding():
				projectile_path.queue_free()

			if projectile.progress_ratio == 1.0:
				var final_point: int = projectile_path.points.find(projectile_path.points.back()) + 1
				var point_position: Vector3 = projectile_path.curve.get_point_position(final_point)
				var ray_position: Vector3 = projectile_path.points.back()

				if final_point:
					projectile_path.curve.set_point_position(final_point, Vector3(point_position.x, 0.0, point_position.z))

					if projectile_path.get("metadata/bounce") == 0:
						projectile_path.global_position.y = ray_position.y + 0.5

					if projectile_path.get("metadata/bounce") == projectile_path.bounces:
						projectile_path.queue_free()

					if is_equal_approx(projectile_path.global_position.y, ray_position.y + 0.5):
						projectile_path.set("metadata/is_on_ground", true)
						projectile_path.set("metadata/bounce", projectile_path.get("metadata/bounce") + 1)
					elif projectile_path.global_position.y > ray_position.y + (projectile_path.bounce_height - 0.2):
						projectile_path.set("metadata/is_on_ground", false)

					if projectile_path.get("metadata/is_on_ground"):
						projectile_path.global_position.y = move_toward(projectile_path.global_position.y, ray_position.y + projectile_path.bounce_height, projectile_path.gravity * delta)
					else:
						projectile_path.global_position.y = move_toward(projectile_path.global_position.y, ray_position.y + 0.5, projectile_path.gravity * delta)
