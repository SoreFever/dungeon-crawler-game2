extends Label
@onready var player = get_node("/root/MainScene/Player")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.is_dying:
		text = "Game Over"
	
