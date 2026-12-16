extends Node

func _process(delta: float) -> void:
	for projectile_path: Path3D in get_children():
		var projectile: PathFollow3D = projectile_path.get_child(0)
		var raycast: RayCast3D = projectile.get_child(0)
		var raycast2: RayCast3D = projectile.get_child(1)

		projectile.progress_ratio = move_toward(projectile.progress_ratio, 1.0, projectile_path.speed * delta)

		if raycast.get_collision_point() and not projectile.progress_ratio == 1.0:
			projectile_path.global_position.y = move_toward(projectile_path.global_position.y, raycast.get_collision_point().y + 0.5, projectile_path.gravity * delta)

		if raycast2.get_collision_point():
			projectile_path.queue_free()

		if projectile.progress_ratio == 1.0:
			if is_equal_approx(projectile_path.global_position.y, raycast.get_collision_point().y + 0.5):
				projectile_path.set("metadata/is_on_ground", true)
				projectile_path.set("metadata/bounce", projectile_path.get("metadata/bounce") + 1)
			elif projectile_path.global_position.y > raycast.get_collision_point().y + (projectile_path.bounce_height - 0.2):
				projectile_path.set("metadata/is_on_ground", false)

			if projectile_path.get("metadata/is_on_ground"):
				projectile_path.global_position.y = move_toward(projectile_path.global_position.y, raycast.get_collision_point().y + projectile_path.bounce_height, projectile_path.gravity * delta)
			else:
				projectile_path.global_position.y = move_toward(projectile_path.global_position.y, raycast.get_collision_point().y + 0.5, projectile_path.gravity * delta)

			if projectile_path.get("metadata/bounce") == projectile_path.bounces:
				projectile_path.queue_free()
