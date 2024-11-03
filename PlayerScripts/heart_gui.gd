extends Panel

@onready var sprite = $Sprite2D

func update(whole: bool):
	if whole: 
		sprite.frame = 2
	else: 
		sprite.frame = 1
