extends Node

func _ready() -> void:
	for map: Node3D in get_children():
		for pad in map.get_node("BouncePads").get_children():
			pad.get_node("Area3D").area_entered.connect(_on_player_enter.bind(pad))

func _on_player_enter(hitbox: Area3D, pad: Node3D) -> void:
	if hitbox.get_parent().get_class() == "CharacterBody3D":
		hitbox.get_parent().velocity -= pad.global_basis.z * pad.get("metadata/force")
