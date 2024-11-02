extends HBoxContainer

@onready var HeartGuiClass = preload("res://PlayerScenes/heart_gui.tscn")

func setMaxHearts(max: int):
	for i in range(max):
		var heart = HeartGuiClass.instantiate()
		add_child(heart)

func updateHearts(currentHealth: int):
	var hearts = get_children()
	
	for i in range(currentHealth):
		hearts[i].update(true)
	
	for i in range(currentHealth,hearts.size()):
		hearts[i].update(false)

func addHearts(currentHealth: int):
	var heart = HeartGuiClass.instantiate()
	add_child(heart)
	updateHearts(currentHealth)
