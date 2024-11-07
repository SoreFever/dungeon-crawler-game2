extends CharacterBody2D
class_name Slime

signal enemies_changed
@export var max_distance := 400.0
@export var accel := 1000.0
@export var vector := Vector2.ZERO
@export var rotate_speed := 0.0
@export var corner := 1
@export var min_speed := 200.0
@export var max_speed := 200.0
@export var this_speed := 100.0
@export var knockback := 300.0
# set to -1 to invert direction
# @export var rebound := 1
@export var y_vector := 0
@export var x_vector := 0
@export var is_hit := false
@export var is_hurt := false
@export var is_dead := false
@export var health := 1
var stopped = false
@onready var player = get_node("/root/MainScene/Player")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# setAsteroidDirection()
	vector = ((player.get_global_position() - position).normalized())
	enemies_changed.connect(get_parent().get_node("SpawnManager").subtract_enemies)
	
	

# Called to set spawn directions for an asteroid.
# Depreciated.
func setAsteroidDirection() -> void:
	$CollisionPolygon2D.rotation_degrees = randf_range(0, 360)
	rotate_speed = randf_range(0, 90)
	$CollisionPolygon2D.scale = Vector2.ONE * randf_range(1.0, 5.0) # Replace with function body.
	# let corner be represented by the cartesian plane roman numerals
	corner = randf_range(1, 4)
	# start offscreen
	# if it's on the right side, start right and move left
	if (corner == 1 or corner == 4):
		position.x += randf_range(0, 400)
		x_vector = -1
	else:
		position.x -= randf_range(0, 400)
		x_vector = 1
	
	# if it's on top side, start up and move down
	if (corner <= 2):
		# position.y -= 400
		y_vector = 1
	else:
		position.y += 700
		y_vector = -1
	
	# assign direction based on above + randomizing
	vector = Vector2(x_vector, y_vector)
	vector = vector.rotated(deg_to_rad(randf_range(-30, 30)))
	
	# assign random speed
	this_speed = randf_range(min_speed, max_speed)
	#assign timer to despawn
	
	# because spawning will hit the ship on frame 1, this prevents that effect
	# $CollisionPolygon2D.disabled = true
	# $ActiveTimer.start(1)
			

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#if is_hit:
		#is_hit = false
		#hurt(delta)

func _physics_process(delta: float) -> void:
	# $CollisionPolygon2D.scale -= Vector2.ONE * shrink_speed*delta
	# $CollisionPolygon2D.rotation_degrees += rotate_speed * delta
	
	# once tiny, delete
	# if $CollisionPolygon2D.scale.x < 0.5:
		# self.queue_free()
	
	# move asteroid along randomized vector
	# velocity += (this_speed * vector * delta)
	
	# if hurt, use movement settings in hurt function
	if is_hurt:
		move_and_slide()
	
	# if on the start cycle of the stop/start timer loop...
	# vector is set by the start timer
	else:
		normalMove(delta)
	
		# $ReboundTimer.start(0.1)
	# velocity = (Vector2.ZERO * 0.0)
	
	# Function for moving when not hurt.
func normalMove(delta: float) -> void:
	if !(stopped):
		velocity += (accel * delta * vector)
		velocity = velocity.limit_length(this_speed)
		$Area2D/CollisionPolygon2D/AnimatedSprite2D.play("hop")
	else:
		velocity = (0 * 0 * Vector2.ZERO)
		$Area2D/CollisionPolygon2D/AnimatedSprite2D.play("stand")
	# collision detection with ship
	# move_and_slide()
	
	if (move_and_slide()):
		var collision = get_last_slide_collision()
		if collision.get_collider().name == "Player":
			pass
			# vector = -vector
			# to let full audio play, instead of immediate deleting
			# we disable collision instead


func hurt() -> void:
	# health -= damage
	health -= 1
	# default invincibility is 4 seconds
	is_hurt = true
	
	$CollisionPolygon2D.disabled = true
	
	$Area2D/CollisionPolygon2D.disabled = true
	# $CPUParticles2D.emitting = true
	# play animations and audio
	$Area2D/CollisionPolygon2D/AnimatedSprite2D.play("hurt")
	$HurtSFX.play(0)
	# move away from player
	vector = -((player.get_global_position() - position).normalized())
	velocity = (knockback * vector)
	if (health <= 0.0):
		dead()
	else:
		$HurtTimer.start(0.25)
	

# Function for when monster is dead.
func dead() -> void:
	$Area2D/CollisionPolygon2D/AnimatedSprite2D.play("dead")
	$CollisionPolygon2D.disabled = true
	$Area2D/CollisionPolygon2D.disabled = true
	$DeadTimer.start(0.5)
			
	# increase score
	# get_node("/root/MainScene/Score").score += 1
	
# or if rock is out too long, delete
# func _on_timer_timeout() -> void:
	# 
func _on_live_timer_timeout() -> void:
	self.queue_free()

# Functions for if asteroid gets hit
# func _on_body_entered(body:Node2D) -> void:
	# pass

# depreciated: now replaced by kinematic collision checks
# func _on_area_2d_body_entered(body: Node2D) -> void:
	# print(body)
	# rebound asteroid
	

# Function to reactivate body after active timer expires

# func _on_active_timer_timeout() -> void:
	# $CollisionPolygon2D.disabled = false
	# pass



# Function to rebound body after active timer expires
# simulating force effect
#func _on_rebound_timer_timeout() -> void:
	#rebound = -1


# Cycle function alongside start timer that decides slime movement.
func _on_stop_timer_timeout() -> void:
	stopped = true
	$StartTimer.start(0.5)
	$StopTimer.stop()

func _on_start_timer_timeout() -> void:
	stopped = false
	vector = ((player.get_global_position() - position).normalized())
	$StopTimer.start(0.5)
	$StartTimer.stop()
	

# Function for hitting the player.
func _on_area_2d_body_entered(body: Node2D) -> void:
	#already have a hurt detection in player
	pass
	#if body == player:
		#player.hurt()
		#vector = -vector
		# player.is_hit = true

# Function for timing out invincibility.
func _on_hurt_timer_timeout() -> void:
	$HurtTimer.stop()
	is_hurt = false
	$CollisionPolygon2D.disabled = false
	$Area2D/CollisionPolygon2D.disabled = false
	# reset movement
	velocity = (0 * Vector2.ZERO)

# Function for having been dead for a while.
func _on_dead_timer_timeout() -> void:
	self.queue_free() # Replace with function body.
	enemies_changed.emit()
	
