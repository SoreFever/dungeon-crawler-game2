extends Node2D

@onready var hearts_container: HBoxContainer = $CanvasLayer/Hearts_Container
@onready var powerup_container: VBoxContainer = $CanvasLayer/PowerupContainer
@onready var player: CharacterBody2D = $Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#hearts_container.setMaxHearts(player.max_hp)
	#hearts_container.updateHearts(player.hp)
	#player.healthChanged.connect(hearts_container.updateHearts)
	#player.healthIncreased.connect(hearts_container.addHearts)
	#powerup_container.setMaxPowerups(4)
	#powerup_container.updatePowerups(player.powerups.size())
	#player.powerupChanged.connect(powerup_container.updatePowerups)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
