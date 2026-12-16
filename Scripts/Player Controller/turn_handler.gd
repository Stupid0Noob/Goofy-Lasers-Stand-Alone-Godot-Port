class_name Player
extends CharacterBody3D

@export_group("Player Character")
@export var speed := 0.0
@export var acceleration := 0.0
@export var rotate_speed := 0.0
@export var jump_power := 0.0
@export var decrease_acceleration := 0.0
@export var health := 100.0

@onready var pivot: Node3D = %Pivot
@onready var camera: Camera3D = %Camera
@onready var player: Node3D = $stickman_armature
@onready var crane: SpringArm3D = %Crane
@onready var _acceleration := acceleration
@onready var forward := player.global_basis.z
@onready var animation_player: AnimationTree = %AnimationTree
@onready var raycast: RayCast3D = %RayCast3D
@onready var raycast2: RayCast3D = %RayCast3D2
@onready var inventory: Node = %Inventory
var last_move_direction := forward
var shift_lock := false

func _enter_tree() -> void:
	set_multiplayer_authority(str(name).to_int())

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("right_mouse") and not shift_lock:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event.is_action_released("right_mouse") and not shift_lock:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event.is_action_pressed("shift_lock"):
		shift_lock = not shift_lock
		
		if shift_lock:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			crane.position.x = 1.0
		else:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			crane.position.x = 0.0

func _physics_process(delta: float) -> void:
	if not is_multiplayer_authority(): return

	var input := Input.get_vector("a", "d", "w", "s")
	var move_direction := pivot.global_basis.z * input.y + camera.global_basis.x * input.x
	move_direction.y = 0.0
	move_direction = move_direction.normalized()

	if not shift_lock:
		if move_direction.length() > 0:
			last_move_direction = move_direction
		
		player.rotation.y = lerp_angle(player.rotation.y, forward.signed_angle_to(last_move_direction, Vector3.UP) , rotate_speed * delta)
	else:
		player.rotation.y = camera.get_node("Marker3D").global_rotation.y
		last_move_direction = -camera.global_basis.z
