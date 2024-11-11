extends Node2D

@onready var player = $"../Player"
@onready var hearts_container: HBoxContainer = $VBoxContainer/Hearts_Container
@onready var dash_gui: Panel = $VBoxContainer/Dash_Gui
## Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Player max hp: " + str(player.max_hp))
	print("Player current hp: " + str(player.hp))
	hearts_container.setMaxHearts(player.max_hp)
	hearts_container.updateHearts(player.hp)
	player.healthChanged.connect(hearts_container.updateHearts)
	dash_gui.update(true)
	player.dashChanged.connect(dash_gui.update)
	
