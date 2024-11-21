extends Label


var default = "PREVIOUS SCORE: "


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.text = default + str(GameState.previous_score)
