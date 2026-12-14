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

func add_or_remove_weapon(slot: Node3D):
	var weapon: Node3D = slot.get_child(0)

	if weapon and not right_handle.get_child(0):
		right_handle.add_child(weapon.duplicate(1), true)
		player.animation_player.play_weapon.rpc(weapon.get("metadata/Type"))
	elif weapon and right_handle.get_child(0).name == weapon.name:
		right_handle.get_child(0).queue_free()
		player.animation_player.play_weapon.rpc("None")
