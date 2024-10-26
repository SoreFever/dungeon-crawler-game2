extends Area2D

@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var n := randi_range(1,4)

func _ready() -> void:
	$Sprite2D.texture = load("res://PlayerAssets/sprites/powerups/base-powerups"+str(n)+".png")

func _on_body_entered(body: Node2D) -> void:
	animation_player.play("pickup_powerup")
