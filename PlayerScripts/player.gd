extends CharacterBody2D

signal healthChanged
signal dashChanged
signal specialChanged

@onready var animation_player := $AnimationPlayer
@onready var state_machine = $AnimationTree.get("parameters/playback")
@onready var attack_sound: AudioStreamPlayer2D = $AnimatedSprite2D/SwordHit/attack_sound
@onready var special_sound: AudioStreamPlayer2D = $AnimatedSprite2D/SwordHit/special_sound
@onready var dash_sound: AudioStreamPlayer2D = $dash_sound
@onready var hurt_sound: AudioStreamPlayer2D = $hurt_sound
@onready var die_sound: AudioStreamPlayer2D = $die_sound
var speed : int
var dash_speed : int
var max_hp : int
var hp : int
var powerups : Array
var can_attack := true
var dashing := false
var can_dash := true
var can_special := true
var is_hurt := false
var can_hurt := true
var is_dying := false
var is_dead := false
var on_second_wind := false
var last_direction := "down"

# If no one is attacking player, player will not constantly take damage.
var attackers := 0

func _ready() -> void:
	speed = GameState.speed
	dash_speed = GameState.dash_speed
	max_hp = GameState.max_hp
	hp = GameState.hp
	powerups = GameState.powerups
	$can_dash_timer.wait_time = GameState.can_dash_wait_time
	$can_special_timer.wait_time = GameState.can_special_timer
	last_direction = GameState.last_direction
	
func _process(delta: float) -> void:
	if attackers > 0:
		hurt()
	

func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide()
	
func get_input():
	var input_direction = Input.get_vector("move_left","move_right",
	"move_up","move_down")
	
	dash_check(input_direction)
	
	# Prevents animations from playing until hurt animation is done
	
	if Input.is_action_just_pressed("attack") and can_attack:
		if on_second_wind:
			can_attack = false
			$can_attack_timer.start()
			state_machine.travel("battack_"+last_direction)
			attack_sound.play()
			return
		else:
			can_attack = false
			$can_attack_timer.start()
			state_machine.travel("attack_"+last_direction)
			attack_sound.play()
			return
	if Input.is_action_just_pressed("special") and can_special:
		if on_second_wind:
			can_special = false
			specialChanged.emit(can_special)
			$can_special_timer.start()
			state_machine.travel("bspecial_"+last_direction)
			special_sound.play()
			return
		else:
			can_special = false
			specialChanged.emit(can_special)
			$can_special_timer.start()
			state_machine.travel("special_"+last_direction)
			special_sound.play()
			return
	if !is_hurt:
		move_check()

func dash_check(input_direction: Vector2):
	if Input.is_action_just_pressed("dash") and can_dash:
		dashing = true
		can_dash = false
		dashChanged.emit(can_dash)
		$dash_timer.start()
		$can_dash_timer.start()
		dash_sound.play()
		
	if dashing:
		velocity = input_direction * dash_speed
	else:
		velocity = input_direction * speed

func move_check():
	if dashing:
		if on_second_wind:
			if velocity.y < 0:
				state_machine.travel("bdash_up")
				last_direction = "up"
			if velocity.y > 0:
				state_machine.travel("bdash_down")
				last_direction = "down"
			if velocity.x > 0:
				state_machine.travel("bdash_right")
				last_direction = "right"
			if velocity.x < 0:
				state_machine.travel("bdash_left")
				last_direction = "left"
			if velocity.x == 0 and velocity.y == 0:
				state_machine.travel("bidle_"+last_direction)
		else:
			if velocity.y < 0:
				state_machine.travel("dash_up")
				last_direction = "up"
			if velocity.y > 0:
				state_machine.travel("dash_down")
				last_direction = "down"
			if velocity.x > 0:
				state_machine.travel("dash_right")
				last_direction = "right"
			if velocity.x < 0:
				state_machine.travel("dash_left")
				last_direction = "left"
			if velocity.x == 0 and velocity.y == 0:
				state_machine.travel("idle_"+last_direction)
	elif on_second_wind:
		if velocity.y < 0:
			state_machine.travel("bwalk_up")
			last_direction = "up"
		if velocity.y > 0:
			state_machine.travel("bwalk_down")
			last_direction = "down"
		if velocity.x > 0:
			state_machine.travel("bwalk_right")
			last_direction = "right"
		if velocity.x < 0:
			state_machine.travel("bwalk_left")
			last_direction = "left"
		if velocity.x == 0 and velocity.y == 0:
			state_machine.travel("bidle_"+last_direction)
	else:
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

# STATES
func hurt():
	if !is_hurt and can_hurt:
		is_hurt = true
		state_machine.travel("hurt_"+last_direction)
		hp -= 1
		hurt_sound.play()
		if on_second_wind:
			die()
		elif hp <= 0:
			second_wind()
		can_hurt = false
		$hurt_timer.start()
		$can_hurt_timer.start()

func die():
	can_hurt = false
	is_dying = true
	on_second_wind = false
	$second_wind_timer.stop()
	print("You're dead")
	state_machine.travel("die")
	die_sound.play()
	set_physics_process(false) # we wont be able to move anymore
	$dying_timer.start()
	

func second_wind():
	on_second_wind = true
	print("Second wind mode")
	$second_wind_timer.start()
	

func buff_movement():
	powerups.append(1) #1 assigned to speed
	print("Gained movement speed")
	if speed < 400: #limit
		speed += 25
	print("Current speed: " + str(speed))


func buff_health(): 
	powerups.append(2) #2 assigned to health
	if hp < max_hp: #limit
		hp += 1
		healthChanged.emit(hp)
		print("Recovered an extra heart")
	print("Current health: " + str(hp))



func buff_dash_cooldown():
	powerups.append(3) #3 assigned to dash cd
	print("Dash cooldown reduced")
	if $can_dash_timer.wait_time > .5: #limit
		$can_dash_timer.wait_time -= .1
	print("Current dash cooldown: " + str($can_dash_timer.wait_time))


func buff_special_cooldown():
	powerups.append(4) #4 assigned to special cd
	print("Special cooldown reduced")
	if $can_special_timer.wait_time > 2: #limit
		$can_special_timer.wait_time -= .1
	print("Current special cooldown: " + str($can_special_timer.wait_time))
	

# Attack checks
func _on_sword_hit_body_entered(body: Node2D) -> void:
	if body.is_in_group("Targets"):
		if on_second_wind:
			on_second_wind = false
			is_hurt = false
			hp = 1
			healthChanged.emit(hp)
			print("Entering normal mode")
			body.hurt() # The enemy's hurt function
			$second_wind_timer.stop()
		else:
			body.hurt()

func _on_damage_zone_body_entered(body: Node2D) -> void:
	if body.is_in_group("Dangers"):
		hurt()
		attackers += 1

# Timers for transition states
func _on_can_attack_timer_timeout() -> void:
	can_attack = true
	
func _on_dash_timer_timeout() -> void:
	dashing = false

func _on_can_dash_timer_timeout() -> void:
	can_dash = true
	dashChanged.emit(can_dash)

func _on_can_special_timer_timeout() -> void:
	can_special = true
	specialChanged.emit(can_special)

func _on_second_wind_timer_timeout() -> void:
	die()

func _on_can_hurt_timer_timeout() -> void:
	can_hurt = true
	
func _on_hurt_timer_timeout() -> void:
	if !(is_dying):
		is_hurt = false

func _on_dying_timer_timeout() -> void:
	is_dying = false
	is_dead = true
	update_score()
	GameState.restart()
	#get_tree().change_scene_to_file("res://eScenes/MainScenes/main_scene.tscn")

func update_score():
	GameState.previous_score = GameState.current_score
	if GameState.current_score > GameState.high_score:
		GameState.high_score = GameState.current_score
	GameState.current_score = 0
	GameState.current_level = 1

func _on_damage_zone_body_exited(body: Node2D) -> void:
	attackers -= 1 # Replace with function body.
