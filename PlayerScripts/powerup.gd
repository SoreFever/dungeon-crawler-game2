extends Area2D

@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var n: int

func _ready() -> void:
	n = randi_range(1,4)
	$Sprite2D.texture = load("res://PlayerAssets/sprites/base-powerups"+str(n)+".png")

func _on_body_entered(body: Node2D) -> void:
	animation_player.play("pickup_powerup")
