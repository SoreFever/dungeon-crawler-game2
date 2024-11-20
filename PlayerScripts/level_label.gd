extends Label

var default_text = "LEVEL: "

func  _ready() -> void:
	self.text = default_text + str(GameState.current_level)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.text = default_text + str(GameState.current_level)
