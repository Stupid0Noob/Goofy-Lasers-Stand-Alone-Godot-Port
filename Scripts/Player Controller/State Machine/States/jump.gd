extends PlayerState

@rpc("call_local")
func enter(previous_state_path: String, data := {}) -> void:
	player.animation_player.set("parameters/Movements/conditions/Falling", false)
	player.animation_player.set("parameters/Movements/conditions/Idle", false)
	player.animation_player.set("parameters/Movements/conditions/Running", false)
	player.animation_player.set("parameters/Movements/conditions/Jump", true)

func exit() -> void:
	pass

func physics_update(delta: float) -> void:
	if not is_multiplayer_authority(): return

	var input_direction := Input.get_vector("a", "d", "w", "s") 
	var move_direction := player.pivot.global_basis.z * input_direction.y + player.camera.global_basis.x * input_direction.x
	move_direction.y = 0.0
	move_direction = move_direction.normalized()

	player.velocity.y = 0.0
	player.acceleration = player._acceleration - player.decrease_acceleration
	player.velocity = player.velocity.move_toward(move_direction * player.speed, player.acceleration * delta)
	player.velocity.y += player.jump_power
	player.move_and_slide()

	finished.emit(FALLING)
