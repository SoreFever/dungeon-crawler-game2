extends Node

var speed := 100
var dash_speed := speed + 500
var max_hp := 3
var hp := 3
var powerups := []
var last_direction := "down"
var can_dash_wait_time :=  1
var can_special_timer := 3

func restart():
	speed = 100
	dash_speed = speed + 500
	max_hp = 3
	hp = 3
	powerups = []
	last_direction = "down"
	can_dash_wait_time =  1
	can_special_timer = 3
