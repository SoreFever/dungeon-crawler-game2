extends Area2D

@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var n: int

func _ready() -> void:
	n = randi_range(1,4)
	$Sprite2D.texture = load("res://assets/sprites/base-powerups"+str(n)+".png")

func _on_body_entered(body: Node2D) -> void:
	if n == 1:
		game_manager.add_attack()
	elif n == 2:
		game_manager.add_special()
	else:
		game_manager.add_dash()
	animation_player.play("pickup_powerup")
