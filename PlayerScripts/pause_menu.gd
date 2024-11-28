extends Control

func _ready() -> void:
	$AnimationPlayer.play("RESET")

func _process(delta: float) -> void:
	testEsc()

func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")

func pause():
	get_tree().paused = true
	$AnimationPlayer.play("blur")

func testEsc():
	if Input.is_action_just_pressed("Pause") and !get_tree().paused:
		pause()
	elif Input.is_action_just_pressed("Pause") and get_tree().paused:
		resume()

func _on_resume_button_pressed() -> void:
	resume()


func _on_restart_button_pressed() -> void:
	resume()
	get_tree().reload_current_scene()
	AudioManager.music_player.play()


func _on_quit_button_pressed() -> void:
	resume()
	AudioManager.music_player.stop()
	AudioManager.music_player_2.play()
	get_tree().change_scene_to_file("res://PlayerScenes/main_menu.tscn")
