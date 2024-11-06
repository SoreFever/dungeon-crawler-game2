extends Node2D

@onready var player = get_node("/root/MainScene/Player")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# health settings
	if player.hp < 3:
		$Health3.texture = load("res://eAssets/heartEmpty.png")
	if player.hp < 2:
		$Health2.texture = load("res://eAssets/heartEmpty.png")
	if player.hp < 1:
		$Health1.texture = load("res://eAssets/heartEmpty.png")
	
	# in case of health powerup
	if player.hp > 1:
		$Health2.texture = load("res://eAssets/heart.png")
	if player.hp > 2:
		$Health3.texture = load("res://eAssets/heart.png")

	# dash settings
	if player.can_dash:
		$Dash.texture = load("res://eAssets/Dash.png")
	else:
		$Dash.texture = load("res://eAssets/noDash.png")
