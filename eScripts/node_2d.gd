extends Node2D
class_name VWall

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Area2D.body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	# back up a bit from the wall, then invert y
	if body.name == "Player":
		if body.position.y > 0:
			body.position.y -= 25
		else:
			body.position.y += 25
		body.position.y = -body.position.y

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
