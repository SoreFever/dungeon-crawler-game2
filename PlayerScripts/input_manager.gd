extends Node

var input_actions = {
	"move_up": "Move up",
	"move_left": "Move left",
	"move_down": "Move down",
	"move_right": "Move right",
	"attack": "Attack",
	"special": "Special",
	"interact": "Interact/Open Door/Pick up powerup",
	"dash": "Dash",
}

var remapping_in_progress = false
var action_to_remap = null
var remapping_button = null

# Dictionary to store custom key mappings (instead of using files)
var custom_key_bindings = {}

# This will be called in _ready() to load the input settings.
func load_input_map():
	# Here you can load the custom bindings if needed
	# For example, initialize with default bindings or load from a saved state
	pass

# This function allows you to remap a key binding
func remap_key(action, new_key_event):
	custom_key_bindings[action] = new_key_event
	# You can optionally update InputMap here if you want to update global bindings
	InputMap.action_erase_events(action)
	InputMap.action_add_event(action, new_key_event)

# Example function for initiating remapping, connecting the UI button
func start_remapping(action, button):
	remapping_in_progress = true
	action_to_remap = action
	remapping_button = button
	button.find_child("LabelInput").text = "Press key to bind..."
