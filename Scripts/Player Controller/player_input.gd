extends Node

@onready var player: CharacterBody3D = get_parent()
@onready var weapon_giver: Node = player.get_parent().get_node("WeaponGiver")

func _input(event: InputEvent) -> void:
	if not is_multiplayer_authority(): return

	if event.is_action_pressed("slot_1"):
		if not player.previous_weapon:
			weapon_giver.give_weapon(player, "firecracker")
			player.animation_player.set("parameters/Weapons/conditions/Light", true)
			player.animation_player.set("parameters/Weapons/conditions/Medium", false)
			player.animation_player.set("parameters/Weapons/conditions/Heavy", false)
		else:
			player.animation_player.set("parameters/Weapons/conditions/Light", false)
			player.animation_player.set("parameters/Weapons/conditions/Medium", false)
			player.animation_player.set("parameters/Weapons/conditions/Heavy", false)
			player.previous_weapon.queue_free()

func _process(delta: float) -> void:
	if not is_multiplayer_authority(): return

	if player.previous_weapon:
		player.animation_player.set("parameters/Unholster/blend_amount", lerp(player.animation_player.get("parameters/Unholster/blend_amount"), 1.0, 10 * delta))
	else:
		player.animation_player.set("parameters/Unholster/blend_amount", lerp(player.animation_player.get("parameters/Unholster/blend_amount"), 0.0, 10 * delta))
