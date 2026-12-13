extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	pass

func exit() -> void:
	pass

func physics_update(delta: float) -> void:
	if not is_multiplayer_authority(): return

	var input_direction := Input.get_vector("a", "d", "w", "s") 
	var move_direction := player.pivot.global_basis.z * input_direction.y + player.camera.global_basis.x * input_direction.x
	var velocity_y := player.velocity.y

	move_direction.y = 0.0
	move_direction = move_direction.normalized()

	player.velocity.y = 0.0
	player.acceleration = player._acceleration - player.decrease_acceleration
	player.velocity = player.velocity.move_toward(move_direction * player.speed, player.acceleration * delta)
	player.velocity.y = velocity_y - 98 * delta
	player.move_and_slide()

	if not player.raycast.is_colliding():
		player.animation_player.set("parameters/Movements/conditions/Falling", true)
		player.animation_player.set("parameters/Movements/conditions/Idle", false)
		player.animation_player.set("parameters/Movements/conditions/Running", false)
		player.animation_player.set("parameters/Movements/conditions/Jump", false)

	if player.raycast2.is_colliding():
		finished.emit(IDLE)
