extends PlayerState

@rpc("call_local")
func enter(previous_state_path: String, data := {}) -> void:
	player.animation_player.set("parameters/Movements/conditions/Falling", false)
	player.animation_player.set("parameters/Movements/conditions/Idle", true)
	player.animation_player.set("parameters/Movements/conditions/Running", false)
	player.animation_player.set("parameters/Movements/conditions/Jump", false)

func exit() -> void:
	pass

func physics_update(delta: float) -> void:
	if not is_multiplayer_authority(): return

	var input_direction := Input.get_vector("a", "d", "w", "s") 

	player.global_position.y = lerp(player.global_position.y, player.raycast.get_collision_point().y + 2, 30 * delta)

	if not player.raycast2.is_colliding():
		finished.emit(FALLING)
	elif Input.is_action_pressed("space") and player.raycast2.is_colliding():
		finished.emit(JUMP)
	elif input_direction:
		finished.emit(WALKING)
