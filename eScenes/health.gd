extends Node2D

@onready var player = $"../Player"
@onready var hearts_container: HBoxContainer = $VBoxContainer/Hearts_Container
@onready var dash_gui: Panel = $VBoxContainer/Dash_Gui

## Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hearts_container.setMaxHearts(player.max_hp)
	hearts_container.updateHearts(player.hp)
	player.healthChanged.connect(hearts_container.updateHearts)
	player.healthIncreased.connect(hearts_container.addHearts)
	dash_gui.update(true)
	player.dashChanged.connect(dash_gui.update)
	
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	## health settings
	#if player.hp < 3:
		#$Health3.texture = load("res://eAssets/heartEmpty.png")
	#if player.hp < 2:
		#$Health2.texture = load("res://eAssets/heartEmpty.png")
	#if player.hp < 1:
		#$Health1.texture = load("res://eAssets/heartEmpty.png")
	#
	## in case of health powerup
	#if player.hp > 1:
		#$Health2.texture = load("res://eAssets/heart.png")
	#if player.hp > 2:
		#$Health3.texture = load("res://eAssets/heart.png")
#
	## dash settings
	#if player.can_dash:
		#$Dash.texture = load("res://eAssets/Dash.png")
	#else:
		#$Dash.texture = load("res://eAssets/noDash.png")
