extends VBoxContainer

@onready var PowerupGuiClass = preload("res://PlayerScenes/powerup_gui.tscn")

func setMaxPowerups(max: int):
	for i in range(max):
		var powerup = PowerupGuiClass.instantiate()
		add_child(powerup)

func updatePowerups(currentPowerups: int):
	var powerups = get_children()
	
	for i in range(currentPowerups):
		powerups[i].update(true)
	
	for i in range(currentPowerups,powerups.size()):
		powerups[i].update(false)
