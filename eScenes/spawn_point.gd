extends Node
class_name SpawnPoint

@export var spawn_rate : float = 0.5
@export var next_time_to_spawn : float = 10.0
@export var obstacle_scene : PackedScene
# @export var obstacle_scene_two : PackedScene
# @export var target_node : Node
@onready var target_scene = get_node("/root/MainScene")
@onready var enemy_array = ["res://eScenes/slime.tscn"]

# set this to amount of enemies in array - 1
@export var enemy_index = 0

@export var spawned = false

# variable to store instance of monster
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
		# roll coinflip to see if spawner activates
		var coinflip = randi_range(0, 1)
		if coinflip == 0:
			var rng = randi_range(0, enemy_index)
			var chosen = enemy_array[rng]
			obstacle_scene = load(chosen)
			monster = obstacle_scene.instantiate()
			monster.global_position = self.global_position
			target_scene.add_child(monster)
			# add to enemy counter before door activates
			$"..".enemies += 1
		spawned = true
	
