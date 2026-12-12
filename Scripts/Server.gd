extends Node

const PORT = 9999
const Player_Model = preload("res://Scenes/player.tscn")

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
	spawn_player(multiplayer.get_unique_id())

func join_server():
	ui.hide()
	enet_peer.create_client(ip_andrew.text, PORT)
	multiplayer.multiplayer_peer = enet_peer

func spawn_player(peer_id):
	var player = Player_Model.instantiate()
	player.name = str(peer_id)
	add_child(player)
