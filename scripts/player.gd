extends CharacterBody2D

@export var speed := 400
@export var dash_speed := 900
var dashing := false
var can_dash := true
var can_special := true
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var last_direction := "down"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var state_machine
var hp = 3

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
	
	if Input.is_action_just_pressed("attack"):
		state_machine.travel("attack_"+last_direction)
		return
	elif Input.is_action_just_pressed("special") and can_special:
		can_special = false
		$can_special_timer.start()
		state_machine.travel("special_"+last_direction)
		return
	elif velocity.y < 0:
		state_machine.travel("walk_up")
		last_direction = "up"
	elif velocity.y > 0:
		state_machine.travel("walk_down")
		last_direction = "down"
	elif velocity.x > 0:
		state_machine.travel("walk_right")
		last_direction = "right"
	elif velocity.x < 0:
		state_machine.travel("walk_left")
		last_direction = "left"
	else:
		state_machine.travel("idle_"+last_direction)
	
	
func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide()


func _on_dash_timer_timeout() -> void:
	dashing = false


func _on_can_dash_timer_timeout() -> void:
	can_dash = true

func _on_can_special_timer_timeout() -> void:
	can_special = true
	

func _on_sword_hit_area_entered(area: Area2D) -> void:
	if area.is_in_group("hurtbox"):
		area.take_damage()

func hurt():
	print("You took 1 damage")
	hp -= 1
	if hp <= 0:
		die()

func die():
	print("You're dead")
	get_tree().reload_current_scene()



func _on_damage_zone_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		hurt()
