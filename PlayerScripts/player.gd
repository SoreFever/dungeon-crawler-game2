extends CharacterBody2D

@export var speed := 400
@export var dash_speed := 900
var dashing := false
var can_dash := true
var can_special := true
var last_direction := "down"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var state_machine
var hp = 3
var is_hurt := false
var is_dying := false
var on_second_wind := false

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
	
	#While still in hurting animation
	if !is_hurt:
		if Input.is_action_just_pressed("attack"):
			state_machine.travel("attack_"+last_direction)
			return
		if Input.is_action_just_pressed("special") and can_special:
			can_special = false
			$can_special_timer.start()
			state_machine.travel("special_"+last_direction)
			return
		if velocity.y < 0:
			state_machine.travel("walk_up")
			last_direction = "up"
		if velocity.y > 0:
			state_machine.travel("walk_down")
			last_direction = "down"
		if velocity.x > 0:
			state_machine.travel("walk_right")
			last_direction = "right"
		if velocity.x < 0:
			state_machine.travel("walk_left")
			last_direction = "left"
		if velocity.x == 0 and velocity.y == 0:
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
		if on_second_wind:
			on_second_wind = false
			hp = 1
			print("Entering normal mode")
			$second_wind_timer.stop()
		area.queue_free()
		print("Killed an enemy")

func hurt():
	if !is_hurt:
		is_hurt = true
		print("You took 1 damage")
		state_machine.travel("hurt_"+last_direction)
		hp -= 1
		if on_second_wind:
			die()
		elif hp <= 0:
			second_wind()
		else:
			$hurt_timer.start()

func die():
	is_dying = true
	on_second_wind = false
	$second_wind_timer.stop()
	print("You're dead")
	state_machine.travel("die")
	set_physics_process(false) # we wont be able to move anymore
	$dying_timer.start()
	

func second_wind():
	on_second_wind = true
	print("Second wind mode")
	$second_wind_timer.start()
	


func _on_damage_zone_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		hurt()


func _on_hurt_timer_timeout() -> void:
	is_hurt = false


func _on_dying_timer_timeout() -> void:
	is_dying = false
	get_tree().reload_current_scene()


func _on_second_wind_timer_timeout() -> void:
	die()
