extends Node

@export var enemies = 0
@export var obstacle_scene : PackedScene
@export var powerup : PackedScene
@onready var target_scene = get_node("/root/MainScene")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#assert(obstacle_scene)
	assert(powerup)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#if enemies <= 0:
		#var door := obstacle_scene.instantiate()
		#door.position = $DoorMarker.position
		#target_scene.add_child(door)
		#
		#var item = powerup.instantiate()
		#item.position = $PowerUpMarker.position
		#target_scene.add_child(item)

# Called when entering a door or something that triggers respawns.
func respawn() -> void:
	var spawners = [$Spawner, $Spawner2, $Spawner3, $Spawner4,
	$Spawner5, $Spawner6, $Spawner7, $Spawner8]
	var spawner_count = 8
	
	# reactivate spawners
	for spawner in range(0, spawner_count - 1):
		spawners[spawner].spawned = false

func subtract_enemies():
	print("Subtracted enemies")
	enemies -= 1
	print("Enemies: " + str(enemies))
	if enemies <= 0:
		#signal that all enemies are dead
		var item = powerup.instantiate()
		item.position = $PowerUpMarker.position
		target_scene.add_child(item)
		pass
