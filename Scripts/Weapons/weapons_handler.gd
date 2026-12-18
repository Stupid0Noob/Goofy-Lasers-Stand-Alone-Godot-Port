extends Node

@onready var player: CharacterBody3D = get_parent()
@onready var handle := player.get_node("RightHand").get_node("Handle")
var projectile_path: Path3D

func _ready() -> void:
	set_multiplayer_authority(str(player.name).to_int())

func _input(event: InputEvent) -> void:
	if not is_multiplayer_authority(): return

	if event.is_action_pressed("left_mouse") and handle.get_child(0):
		spawn_visual.rpc()

@rpc("call_local")
func spawn_visual():
	var weapon := handle.get_child(0)
	var projectile: Path3D = load("res://Scenes/Weapons/Projectiles/" + weapon.name + "_orb.tscn").instantiate()
	projectile.global_position = handle.global_position
	projectile.rotation = player.player.global_rotation

	Game.Root.get_node("Projectiles").add_child(projectile)
	projectile_path = projectile

	player.animation_player.play_shoot.rpc()
