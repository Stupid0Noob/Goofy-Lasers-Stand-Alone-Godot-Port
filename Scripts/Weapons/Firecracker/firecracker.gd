extends Node3D

@export var type := ""

@onready var player: CharacterBody3D = get_parent().get_parent().get_parent()

const projectile_model := preload("res://Scenes/Weapons/Projectiles/Firecracker_orb.tscn")

func _ready() -> void:
	set_multiplayer_authority(str(player.name).to_int())

func _input(event: InputEvent) -> void:
	if not is_multiplayer_authority(): return

	if event.is_action_pressed("left_mouse"):
		spawn_visual.rpc()

@rpc("call_local")
func spawn_visual():
	var projectile := projectile_model.instantiate()
	projectile.global_position = player.get_node("RightHand").get_node("Handle").global_position
	projectile.rotation = player.player.global_rotation

	Game.Root.get_node("Projectiles").add_child(projectile)
