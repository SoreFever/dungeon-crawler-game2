extends Area2D
@onready var player := $"../Player"

var entered := false

# opening logic is in SpawnManager
func _on_area_entered(area: Area2D) -> void:
	entered = true
	if (get_parent().get_node("SpawnManager").enemies == 0) and (get_parent().get_node("SpawnManager").item == null or get_parent().get_node("SpawnManager").item.picked_up):
		$CanvasLayer/Door.material.set("shader_parameter/width", 4.0);

func _on_area_exited(area: Area2D) -> void:
	entered = false
	$CanvasLayer/Door.material.set("shader_parameter/width", 0.0);

func _physics_process(delta: float) -> void:
	## door is single use
	
	if entered and get_parent().get_node("SpawnManager").enemies == 0 and (get_parent().get_node("SpawnManager").item == null or get_parent().get_node("SpawnManager").item.picked_up):
		if Input.is_action_just_pressed("interact"):
			# Save the game state before we changed states
			GameState.speed = player.speed
			GameState.dash_speed = player.dash_speed
			GameState.max_hp = player.max_hp
			GameState.hp = player.hp
			GameState.powerups = player.powerups
			GameState.can_dash_wait_time = player.get_node("can_dash_timer").wait_time
			GameState.can_special_timer = player.get_node("can_special_timer").wait_time
			GameState.last_direction = player.last_direction
			GameState.current_level += 1
			
			var name_list = ["DL","RL","UL","RDL","URL","A"]
			var random_name = name_list[randi_range(0,len(name_list)-1)]
			get_tree().change_scene_to_file("res://eScenes/MainScenes/R-"+random_name+".tscn")

			#get_tree().change_scene_to_file("res://eScenes/MainScenes/main_scene-R.tscn")
			
