extends Area2D
@onready var player = get_node("/root/MainScene/Player")

var entered := false
# opening logic is in SpawnManager
func _on_area_entered(area: Area2D) -> void:
	entered = true


func _on_area_exited(area: Area2D) -> void:
	entered = false

func _physics_process(delta: float) -> void:
	## door is single use
	#if entered:
		## if Input.is_action_just_pressed("interact"):
		#player.position = $"../PlayerMarker".position
		#$"..".respawn()
		#self.queue_free()
		
	if entered and get_parent().get_node("SpawnManager").enemies == 0:
		if Input.is_action_just_pressed("interact"):
			get_tree().change_scene_to_file("res://eScenes/main_scene_2.tscn")
			# Need to figure out how to transfer the player without making a new one
