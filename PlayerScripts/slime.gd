extends CharacterBody2D

var speed = 30
var player_chasing = false
var player = null

func _physics_process(delta: float) -> void:
	if player_chasing:
		position += (player.position-position)/speed
		$AnimatedSprite2D.play("walk")
		if (player.position.x-position.x)<0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	else:
		$AnimatedSprite2D.play("idle")

func _on_detection_body_entered(body: Node2D) -> void:
	player = body
	player_chasing = true
	


func _on_detection_body_exited(body: Node2D) -> void:
	player = null
	player_chasing = false
