extends Node2D


## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#$Area2D.body_entered.connect(_on_body_entered)
#
#func _on_body_entered(body: Node2D) -> void:
	## back up a bit from the wall, then invert x
	## if body.name == "Player":
	#if body.position.x > 0:
		#body.position.x -= 5
	#else:
		#body.position.x += 5
	## body.position.x = -body.position.x
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
