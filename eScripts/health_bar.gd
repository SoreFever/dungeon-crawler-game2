extends Node2D
@export var health := 0.0
@export var max_health := 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = (get_node("/root/MainScene/Player").health)
	max_health = (get_node("/root/MainScene/Player").max_health)
	$Label.text = "Health: %s" % health
	$ProgressBar.max_value = max_health
	$ProgressBar.value = health


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	health = (get_node("/root/MainScene/Player").health)
	$ProgressBar.value = health
	$Label.text = "Health: %s" % health
