extends Control


@onready var input_button_scene = preload("res://PlayerScenes/input_button.tscn")
@onready var action_list = $PanelContainer/MarginContainer/VBoxContainer/ScrollContainer/ActionList


func  _ready() -> void:
	_create_action_list()
	

func _create_action_list():
	InputMap.load_from_project_settings()
	for item in action_list.get_children():
		item.queue_free()
	
	var current_inputs = InputManager.input_actions
	if len(InputManager.custom_key_bindings) > 0:
		current_inputs = InputManager.custom_key_bindings
	
	for action in current_inputs.keys():
		var button = input_button_scene.instantiate()
		var action_label = button.find_child("LabelAction")
		var input_label = button.find_child("LabelInput")
		
		action_label.text = current_inputs[action]
		
		var events = InputMap.action_get_events(action)
		if events.size() > 0:
			input_label.text = events[0].as_text().trim_suffix(" (Physical)")
		else:
			input_label.text = ""
			
		action_list.add_child(button)
		button.pressed.connect(_on_input_button_pressed.bind(button,action))

func _on_input_button_pressed(button, action):
	if not InputManager.remapping_in_progress:
		InputManager.start_remapping(action,button)
		

func _input(event):
	if InputManager.remapping_in_progress:
		if event is InputEventKey:
			var key_event = event
			InputManager.remap_key(InputManager.action_to_remap, key_event)
			_update_action_list(InputManager.remapping_button, key_event)
			InputManager.remapping_in_progress = false
			InputManager.action_to_remap = null
			InputManager.remapping_button = null
			accept_event()


func _update_action_list(button,event):
	button.find_child("LabelInput").text = event.as_text().trim_suffix(" (Physical)")


func _on_reset_button_pressed() -> void:
	_create_action_list()


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://PlayerScenes/main_menu.tscn")
