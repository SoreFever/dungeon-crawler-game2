extends Node
class_name SpawnPoint

@export var spawn_rate : float = 0.5
@export var next_time_to_spawn : float = 10.0
@export var obstacle_scene : PackedScene
# @export var obstacle_scene_two : PackedScene
# @export var target_node : Node
@onready var target_scene = get_node("/root/MainScene")
@onready var enemy_array = ["res://eScenes/skeleton.tscn",
"res://eScenes/slime.tscn","res://eScenes/zombie.tscn"]
@export var enemy_index = 2
@export var spawned = false
var monster


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
		
	# put spawn in process instead of ready so the spawn point has a position
	#if !spawned:
		#var select = randf_range(0, enemy_index)
		#var choice = load("res://eScenes/slime.tscn").instantiate()
		#choice.position = self.position
		#target_scene.add_child(choice)
	#else:
		#self.queue_free()

# spawning must be done in here, otherwise monster won't load
func _physics_process(delta: float) -> void:
	if !spawned:
		var rng = randi_range(0, enemy_index)
		var chosen = enemy_array[rng]
		obstacle_scene = load(chosen)
		monster = obstacle_scene.instantiate()
		monster.global_position = self.global_position
		target_scene.add_child(monster)
		spawned = true
	else:
		self.queue_free()
	
