extends Node3D

const PORT = 9999

@onready var workspace: Node
@onready var host_button: Button = %Host
@onready var join_button: Button = %Join
@onready var ip_andrew: LineEdit = %IP
@onready var ui: CanvasLayer = $"CanvasLayer"
var enet_peer = ENetMultiplayerPeer.new()

func _ready() -> void:
	host_button.button_down.connect(create_server)
	join_button.button_down.connect(join_server)

func create_server():
	ui.hide()
	enet_peer.create_server(PORT)
	multiplayer.multiplayer_peer = enet_peer
	multiplayer.peer_connected.connect(spawn_player)
	multiplayer.peer_disconnected.connect(kill_player)
	spawn_player(multiplayer.get_unique_id())

func join_server():
	ui.hide()
	enet_peer.create_client(ip_andrew.text, PORT)
	multiplayer.multiplayer_peer = enet_peer

func spawn_player(peer_id):
	var player = preload("uid://4hkrxtkoqaei").instantiate()

	player.name = str(peer_id)
	add_child(player)

func kill_player(peer_id):
	var player = get_node_or_null(str(peer_id))
	var death_particles = preload("uid://bq78pgjf5vsjt").instantiate()

	if player:
		add_child(death_particles)
		death_particles.global_position = player.global_position
		death_particles.rotation = player.player.global_rotation

		player.queue_free()
