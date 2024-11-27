extends Node

#Player
var speed := 400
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
var time: float = 0.0;
var stopped: bool = false;

#Input settings


func restart():
	speed = 400
	dash_speed = speed + 500
	max_hp = 3
	hp = 3
	powerups = []
	last_direction = "down"
	can_dash_wait_time =  1.5
	can_special_timer = 3
	time = 0.0;

func _process(delta: float) -> void:
	if (stopped):
		return
	time += delta;

func formattedTime() -> String:
	var seconds = fmod(time, 60);
	var minutes = floor(fmod(time, 3600) / 60);
	var hours = floor(time / 3600);
	
	return "%02d:%02d:%02d" % [hours, minutes, seconds];
