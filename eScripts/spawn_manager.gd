extends Node
class_name SpawnManager

@export var spawn_rate : float = 0.5
@export var next_time_to_spawn : float = 10.0
@export var obstacle_scene : PackedScene
# @export var obstacle_scene_two : PackedScene
# @export var target_node : Node
@onready var target_scene = get_node("/root/MainScene")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(obstacle_scene)
	# assert(obstacle_scene_two)
	# assert(target_node) # Replace with function body.
	next_time_to_spawn = Time.get_unix_time_from_system() + (1.0/spawn_rate)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if Time.get_unix_time_from_system() >= next_time_to_spawn:
		var new_bullet := obstacle_scene.instantiate()
		new_bullet.position = $"..".position
		target_scene.add_child(new_bullet)
		next_time_to_spawn = Time.get_unix_time_from_system() + (1.0 / spawn_rate)
	
	#if Input.is_action_just_pressed("ui_select"):
		#var new_bullet := obstacle_scene_two.instantiate()
		#target_node.add_child(new_bullet)
