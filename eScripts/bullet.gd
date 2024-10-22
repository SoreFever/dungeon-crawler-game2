extends CharacterBody2D
class_name Bullet

@export var max_speed := 100
@export var accel := 500.0
@export var vector := Vector2.ZERO
@export var rotate_speed := 4.0
@export var is_hit := false
@export var is_hurt := false
@export var hurt_timer = 0.0
@export var health = 3.0
@export var is_dead = false
@onready var player = get_node("/root/MainScene/Player")
# initial position is set by skeleton spawn manager


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# print_debug(global_position)
	# $CollisionShape2D/PlayerSprite/Area2D.body_entered.connect(_on_area_2d_body_entered)
	# get the opposite of player's direction
	# get direction from skelly to player
	vector = ((player.get_global_position() - position).normalized())
	# base case, because player initially doesn't move
	# unfortunately we start with two bullets but ehh
	# if vector == Vector2.ZERO:
		# vector = Vector2(-1, 0)
	# global_position = get_node("/root/MainScene/Player").global_position
	# rotation = get_node("/root/MainScene/Player").rotation
	# self.visible = false
	
	$AudioStreamPlayer2D.play(0)


# depreciated, collision detection is now in move
# func _on_area_2d_body_entered(body: Node2D) -> void:
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_select"):
		self.visible = true
	
# too lazy to remove this from copypaste
func hurt(delta:float) -> void:
	health -= 1.0
	# default invincibility is 4 seconds
	$CollisionShape2D.disabled = true
	$CollisionShape2D/PlayerSprite/Area2D/CollisionShape2D.disabled = true
	# hurt_timer = delta + 4.0
	# default stun is 2 seconds
	is_hurt = true
	$CollisionShape2D/PlayerSprite.play("ouch")
	velocity = (0 * Vector2.ZERO)
	if (health <= 0.0):
		is_dead = true 
	$HurtTimer.start(1)

# on timer expiry, restart or give player control
	
func _on_hurt_timer_timeout() -> void:
	is_hurt = false	
	$CollisionShape2D.disabled = false
	$CollisionShape2D/PlayerSprite/Area2D/CollisionShape2D.disabled = false
	if (is_dead):
		get_tree().change_scene_to_file("res://main_scene.tscn")
	

func _physics_process(delta: float) -> void:
	# writing to rotation
	# workaround to rebuild contacts due to scaling collision body
	
	self.rotation -= 0.0
	
	# dear godot: please let me make a ship variable referencing the animated sprite
	# inputs
	
	move(delta)
		
# shoot a gun every time spacebar is pressed
func attack(delta: float) -> void:
	# vector = -(Vector2(1,0).rotated(self.rotation))
	velocity = (accel * delta * vector)
	$CollisionShape2D/PlayerSprite.play("shoot")

# carry over velocity from last frame into the next
func move(delta: float) -> void:
	velocity += (max_speed * delta * vector)
	velocity = velocity.limit_length(max_speed)
	# move_and_slide()
	# if hit by rocks...
	if move_and_slide():
		$HitAudio.play(0)
		self.queue_free()


func _on_timer_timeout() -> void:
	pass # Replace with function body.

# Delete bullet after one second.
func _on_expire_timer_timeout() -> void:
	self.queue_free()
