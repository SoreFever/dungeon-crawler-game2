extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var speed := 60
@export var direction := 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.x >= 100:
		direction = -1
		animated_sprite_2d.flip_h = true
	if position.x <= -100:
		direction = 1
		animated_sprite_2d.flip_h = false
	position.x += direction * speed * delta
	
