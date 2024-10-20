extends CanvasLayer

@onready var game_manager: Node = %GameManager
@onready var attack_level: Label = $AttackLevel
@onready var special_level: Label = $SpecialLevel
@onready var dash_level: Label = $DashLevel

func _ready() -> void:
	attack_level.text = "Attack Level: " + str(game_manager.attack_level)
	special_level.text = "Special Level: " + str(game_manager.special_level)
	dash_level.text = "Dash Level: " + str(game_manager.dash_level)

func _physics_process(delta: float) -> void:
	attack_level.text = "Attack Level: " + str(game_manager.attack_level)
	special_level.text = "Special Level: " + str(game_manager.special_level)
	dash_level.text = "Dash Level: " + str(game_manager.dash_level)
