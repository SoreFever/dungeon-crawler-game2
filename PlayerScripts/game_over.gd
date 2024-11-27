extends Control

func _ready() -> void:
	$AnimationPlayer.play("RESET")
	self.visible = false

func _process(delta: float) -> void:
	testIsPlayerDead()

func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")

func pause():
	get_tree().paused = true
	$AnimationPlayer.play("blur")

func testIsPlayerDead():
	if get_parent().get_parent().get_node("Player").is_dead and !get_tree().paused:
		self.visible = true
		$GameOverTheme.play(0.5)
		pause()


func _on_restart_button_pressed() -> void:
	$GameOverTheme.stop()
	resume()
	get_tree().change_scene_to_file("res://eScenes/MainScenes/main_scene.tscn")
	AudioManager.music_player.play()


func _on_quit_button_pressed() -> void:
	resume()
	$GameOverTheme.stop()
	AudioManager.music_player.stop()
	AudioManager.music_player_2.play()
	get_tree().change_scene_to_file("res://PlayerScenes/main_menu.tscn")
