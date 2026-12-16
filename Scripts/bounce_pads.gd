extends Node

func _ready() -> void:
	for pad: Node3D in $".".get_children():
		pad.get_node("Area3D").area_entered.connect(_on_player_enter.bind(pad))

func _on_player_enter(hitbox: Area3D, pad: Node3D) -> void:
	if hitbox.get_parent().get_class() == "CharacterBody3D":
		hitbox.get_parent().velocity += pad.global_basis.y * 200
