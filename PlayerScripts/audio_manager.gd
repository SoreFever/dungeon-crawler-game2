extends Node

var music_player
var music_player_2

func _ready() -> void:
	if not music_player:
		music_player = AudioStreamPlayer2D.new()
		music_player.stream = load("res://sfx/2018-11-28_-_Action_Fight_-_David_Fesliyan.mp3")
		music_player.bus = "BGM"
		add_child(music_player)
		print("Music player added")
		
	if not music_player_2:
		music_player_2 = AudioStreamPlayer2D.new()
		music_player_2.stream = load("res://PlayerAssets/music/Planning.mp3")
		music_player_2.bus = "BGM"
		add_child(music_player_2)
		music_player_2.play()
		print("Music player 2 added")
