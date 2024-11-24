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
	$GameOverTheme.stop()
	get_tree().quit()
