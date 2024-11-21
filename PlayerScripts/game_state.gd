extends Node

#Player
var speed := 200
var dash_speed := speed + 500
var max_hp := 3
var hp := 3
var powerups := []
var last_direction := "down"
var can_dash_wait_time :=  1.5
var can_special_timer := 3

#HUD
var high_score := 0
var current_score: int
var previous_score: int
var current_level := 1

func restart():
	speed = 200
	dash_speed = speed + 500
	max_hp = 3
	hp = 3
	powerups = []
	last_direction = "down"
	can_dash_wait_time =  1.5
	can_special_timer = 3
