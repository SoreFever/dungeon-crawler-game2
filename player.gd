extends CharacterBody2D
#class_name Player

@export var max_speed := 500.0
@export var accel := 1000.0
@export var vector := Vector2.ZERO
@export var rotate_speed := 4.0
@export var is_hit := false
@export var is_hurt := false
@export var hurt_timer := 0.0
@export var health := 2.0
@export var max_health := 2.0
@export var is_dead := false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print_debug(global_position)
	# $CollisionShape2D/PlayerSprite/Area2D.body_entered.connect(_on_area_2d_body_entered)


# depreciated, collision detection is now in move
# func _on_area_2d_body_entered(body: Node2D) -> void:
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (is_hit):
		is_hit = false
		hurt(delta)

func hurt(delta:float) -> void:
	health -= 1.0
	# default invincibility is 4 seconds
	$CollisionShape2D.disabled = true
	$CollisionShape2D/PlayerSprite/Area2D/CollisionShape2D.disabled = true
	$CPUParticles2D.emitting = true
	# hurt_timer = delta + 4.0
	# default stun is 2 seconds
	is_hurt = true
	# play animations and audio
	$CollisionShape2D/PlayerSprite.play("ouch")
	$AudioStreamPlayer2D.play(0)
	velocity = (0 * Vector2.ZERO)
	if (health <= 0.0):
		is_dead = true 
	$HurtTimer.start(1)

# on timer expiry, restart or give player control
	
func _on_hurt_timer_timeout() -> void:
	is_hurt = false	
	
	if (is_dead):
		visible = false
		# wait a sec, then restart
		$DeadTimer.start(1)
	else:
		$CollisionShape2D.disabled = false
		$CollisionShape2D/PlayerSprite/Area2D/CollisionShape2D.disabled = false
		$CPUParticles2D.emitting = false
	

func _physics_process(delta: float) -> void:
	# writing to rotation
	# workaround to rebuild contacts due to scaling collision body
	
	self.rotation -= 0.0
	
	# dear godot: please let me make a ship variable referencing the animated sprite
	# inputs
	# if !(is_hurt):
		#if Input.is_action_pressed("ui_left"):
			#self.rotation -= delta*rotate_speed
			#$CollisionShape2D/PlayerSprite.play("turn_left")
		#
		#if Input.is_action_pressed("ui_right"):
			#self.rotation += delta*rotate_speed
			#$CollisionShape2D/PlayerSprite.play("turn_right")
	#
		#if Input.is_action_just_pressed("ui_select"):
			#attack(delta)
		#
		#if (Input.is_anything_pressed()==false):
			#$CollisionShape2D/PlayerSprite.play("idle")
		#
	#velocity = (player.get_global_position() - position).normalized() * movementSpeed * delta
	
	move(delta)
		
# shoot a gun every time spacebar is pressed
func attack(delta: float) -> void:
	vector = -(Vector2(1,0).rotated(self.rotation))
	velocity -= (accel * delta * vector)
	$CollisionShape2D/PlayerSprite.play("shoot")

# carry over velocity from last frame into the next
func move(delta: float) -> void:
	
	velocity = velocity.limit_length(max_speed)
	move_and_slide()
	# if hit by rocks...
	if move_and_slide():
		is_hit = true


func _on_timer_timeout() -> void:
	pass # Replace with function body.


func _on_dead_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://main_scene.tscn")
