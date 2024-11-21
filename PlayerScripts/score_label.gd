extends Label

var default_text = "SCORE: "

func  _ready() -> void:
	self.text = default_text + str(GameState.current_score)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.text = default_text + str(GameState.current_score)
