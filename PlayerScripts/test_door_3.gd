extends Area2D

var entered := false

func _on_area_entered(area: Area2D) -> void:
	entered = true

func _on_area_exited(area: Area2D) -> void:
	entered = false

func _physics_process(delta: float) -> void:
	if entered and get_parent().get_node("SpawnManager").enemies == 0:
		if Input.is_action_just_pressed("interact"):
			get_tree().change_scene_to_file("res://eScenes/main_scene_4.tscn")
