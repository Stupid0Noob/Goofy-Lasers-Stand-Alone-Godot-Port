extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	player.animation_player.play("running")

func exit() -> void:
	pass

func physics_update(delta: float) -> void:
	var input_direction := Input.get_vector("a", "d", "w", "s") 
	var move_direction := player.pivot.global_basis.z * input_direction.y + player.camera.global_basis.x * input_direction.x
	move_direction.y = 0.0
	move_direction = move_direction.normalized()

	player.global_position.y = lerp(player.global_position.y, player.raycast.get_collision_point().y + 2, 30 * delta)
	player.acceleration = player._acceleration
	player.velocity = player.velocity.move_toward(move_direction * player.speed, player.acceleration * delta)
	player.move_and_slide()

	if not player.raycast2.is_colliding():
		finished.emit(FALLING)
	elif Input.is_action_pressed("space") and player.raycast2.is_colliding():
		finished.emit(JUMP)
	elif player.velocity.length() < 1:
		finished.emit(IDLE)
