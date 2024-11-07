extends Node

var music_player

func _ready() -> void:
	if not music_player:
		music_player = AudioStreamPlayer2D.new()
		music_player.stream = load("res://sfx/2018-11-28_-_Action_Fight_-_David_Fesliyan.mp3")
		add_child(music_player)
		print("Music player added")
