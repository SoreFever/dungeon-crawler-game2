extends CharacterBody2D

@export var speed = 400
@export var dash_speed = 900
var dashing = false
var can_dash = true
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var last_direction = "down"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var state_machine

func _ready() -> void:
	state_machine = $AnimationTree.get("parameters/playback")

func get_input():
	var input_direction = Input.get_vector("move_left","move_right",
	"move_up","move_down")
	
	if Input.is_action_just_pressed("dash") and can_dash:
		dashing = true
		can_dash = false
		$dash_timer.start()
		$can_dash_timer.start()
	
	if dashing:
		velocity = input_direction * dash_speed
	else:
		velocity = input_direction * speed
	
	if Input.is_action_pressed("attack"):
		state_machine.travel("attack_"+last_direction)
		return
		#animated_sprite.play("attack_"+last_direction)
	elif Input.is_action_pressed("special"):
		state_machine.travel("special_"+last_direction)
		return
		#animated_sprite.play("special_"+last_direction)
	elif Input.is_action_pressed("move_up"):
		#animated_sprite.play("walk_up")
		state_machine.travel("walk_up")
		last_direction = "up"
	elif Input.is_action_pressed("move_down"):
		#animated_sprite.play("walk_down")
		state_machine.travel("walk_down")
		last_direction = "down"
	elif Input.is_action_pressed("move_right"):
		#animated_sprite.play("walk_right")
		state_machine.travel("walk_right")
		last_direction = "right"
	elif Input.is_action_pressed("move_left"):
		state_machine.travel("walk_left")
		#animated_sprite.play("walk_left")
		last_direction = "left"
	else:
		state_machine.travel("idle_"+last_direction)
		#animated_sprite.play("idle_"+last_direction)
	
	
func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide()


func _on_dash_timer_timeout() -> void:
	dashing = false


func _on_can_dash_timer_timeout() -> void:
	can_dash = true


func _on_sword_hit_area_entered(area: Area2D) -> void:
	if area.is_in_group("hurtbox"):
		area.take_damage()
