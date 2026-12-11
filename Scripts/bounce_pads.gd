extends Node

@onready var player: CharacterBody3D = %Player

func _ready() -> void:
	for pad: Node3D in $".".get_children():
		pad.get_node("Area3D").area_entered.connect(_on_player_enter.bind(pad))

func _on_player_enter(hitbox: Area3D, pad: Node3D) -> void:
	if hitbox == player.get_node("Hitbox"):
		player.velocity += pad.global_basis.y * 100
		player.move_and_slide()
