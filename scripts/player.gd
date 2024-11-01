extends CharacterBody2D

@export var speed = 400
@export var dash_speed = 900
var dashing = false
var can_dash = true
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var last_direction = Vector2(0,1)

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
	
	if Input.is_action_pressed("move_up"):
		animated_sprite.play("walk_up")
		last_direction = Vector2(0,-1)
	elif Input.is_action_pressed("move_down"):
		animated_sprite.play("walk_down")
		last_direction = Vector2(0,1)
	elif Input.is_action_pressed("move_right"):
		animated_sprite.play("walk_right")
		last_direction = Vector2(1,0)
	elif Input.is_action_pressed("move_left"):
		animated_sprite.play("walk_left")
		last_direction = Vector2(-1,0)
	else:
		if last_direction == Vector2(-1,0):
			if animated_sprite.animation_finished:
				animated_sprite.play("idle_left")
			if Input.is_action_pressed("attack"):
				animated_sprite.play("attack_left")
		elif last_direction == Vector2(1,0):
			if animated_sprite.animation_finished:
				animated_sprite.play("idle_right")
			if Input.is_action_pressed("attack"):
				animated_sprite.play("attack_right")
		elif last_direction == Vector2(0,-1):
			if animated_sprite.animation_finished:	
				animated_sprite.play("idle_up")
			if Input.is_action_pressed("attack"):
				animated_sprite.play("attack_up")
		elif last_direction == Vector2(0,1):
			if animated_sprite.animation_finished:
				animated_sprite.play("idle_down")
			if Input.is_action_pressed("attack"):
				animated_sprite.play("attack_down")
				animated_sprite.animation_finished
	
func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide()


func _on_dash_timer_timeout() -> void:
	dashing = false


func _on_can_dash_timer_timeout() -> void:
	can_dash = true
