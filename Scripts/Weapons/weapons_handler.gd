extends Node

@onready var player: CharacterBody3D = get_parent()
@onready var handle := player.get_node("RightHand").get_node("Handle")

func _ready() -> void:
	set_multiplayer_authority(str(player.name).to_int())

func _input(event: InputEvent) -> void:
	if not is_multiplayer_authority(): return

	if event.is_action_pressed("left_mouse") and handle.get_child(0):
		spawn_visual.rpc()

@rpc("call_local")
func spawn_visual():
	var weapon := handle.get_child(0)
	var projectile_model := load("res://Scenes/Weapons/Projectiles/" + weapon.name + "_orb.tscn")
	var projectile: Path3D = projectile_model.instantiate()
	projectile.global_position = handle.global_position
	projectile.rotation = player.player.global_rotation

	Game.Root.get_node("Projectiles").add_child(projectile)

	player.animation_player.play_shoot.rpc()
