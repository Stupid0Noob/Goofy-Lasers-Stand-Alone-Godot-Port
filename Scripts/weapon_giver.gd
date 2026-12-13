extends Node

func give_weapon(player: CharacterBody3D, name: String):
	if player.get_class() == "CharacterBody3D":
		var weapon: Node3D = load("res://Scenes/Weapons/" + name + ".tscn").instantiate()

		player.get_node("RightHand").get_node("Handle").add_child(weapon)
		player.previous_weapon = weapon
