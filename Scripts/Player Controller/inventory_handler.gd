extends Node

@onready var player: CharacterBody3D = get_parent()
@onready var right_handle: Marker3D = player.get_node("RightHand").get_node("Handle")
@onready var left_handle: Marker3D = player.get_node("LeftHand").get_node("Handle")

func _input(event: InputEvent) -> void:
	if not is_multiplayer_authority(): return

	if event.is_action_pressed("slot_1"):
		add_or_remove_weapon(get_node("Slot1"))
	elif event.is_action_pressed("slot_2"):
		add_or_remove_weapon(get_node("Slot2"))
	elif event.is_action_pressed("slot_3"):
		add_or_remove_weapon(get_node("Slot3"))
	elif event.is_action_pressed("slot_4"):
		add_or_remove_weapon(get_node("Slot4"))

func add_or_remove_weapon(slot: Node):
	var weapon: Node = slot.get_child(0)

	if weapon and not right_handle.get_child(0):
		var real_weapon: Node3D = load("res://Scenes/Weapons/" + weapon.name + ".tscn").instantiate()

		right_handle.add_child(real_weapon, true)
		player.animation_player.play_weapon.rpc(real_weapon.get("metadata/Type"))
	elif weapon and right_handle.get_child(0).name == weapon.name:
		right_handle.get_child(0).queue_free()
		player.animation_player.play_weapon.rpc("None")
	elif weapon and right_handle.get_child(0).name != weapon.name:
		var real_weapon: Node3D = load("res://Scenes/Weapons/" + weapon.name + ".tscn").instantiate()

		right_handle.get_child(0).queue_free()
		right_handle.add_child(real_weapon, true)
		player.animation_player.play_weapon.rpc(real_weapon.get("metadata/Type"))
