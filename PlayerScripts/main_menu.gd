extends Control


func _on_play_pressed() -> void:
	AudioManager.music_player_2.stop()
	AudioManager.music_player.play()
	get_tree().change_scene_to_file("res://eScenes/MainScenes/main_scene.tscn")


func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://PlayerScenes/option_menu.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_controls_pressed() -> void:
	get_tree().change_scene_to_file("res://PlayerScenes/input_settings.tscn")
