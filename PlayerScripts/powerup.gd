extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var n := randi_range(1,4)
@export var effects := ["Movement","Health","DashCD","SpecialCD"]
var powerup_entered := false
var picked_up := false

func _ready() -> void:
	$Sprite2D.texture = load("res://PlayerAssets/sprites/powerups/base-powerups"+str(n)+".png")

func _on_area_entered(area: Area2D) -> void:
	powerup_entered = true
	$Sprite2D.material.set("shader_parameter/width", 1.0);

func _on_area_exited(area: Area2D) -> void:
	powerup_entered = false
	$Sprite2D.material.set("shader_parameter/width", 0.0);

func _physics_process(delta: float) -> void:
	if powerup_entered and Input.is_action_just_pressed("interact"):
		picked_up = true
		animation_player.play("pickup_powerup")
		var player = get_parent().get_node("Player")
		if effects[n-1] == "Movement":
			# movement speed
			player.buff_movement()
		elif effects[n-1] == "Health":
			# add a heart
			player.buff_health()
		elif effects[n-1] == "DashCD":
			# reduce dash cooldown
			player.buff_dash_cooldown()
		elif effects[n-1] == "SpecialCD":
			# reduce special cooldown
			player.buff_special_cooldown()
