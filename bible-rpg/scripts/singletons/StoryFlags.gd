extends Node

# Story Flags Singleton (Autoload)
# Manages all story progression flags for Version 1

# Dictionary of all story flags for MVP
var flags: Dictionary = {
	# Garden of Eden flags
	"MET_ADAM": false,
	
	# Animal naming quest
	"NAMED_LION": false,
	"NAMED_EAGLE": false,
	"ANIMAL_NAMING_COMPLETE": false,
	
	# The Fall sequence
	"WARNING_CHOICE_MADE": false,
	"FALL_OCCURRED": false,
}

# Signal emitted when a flag changes
signal flag_changed(flag_name: String, value: bool)

func _ready() -> void:
	print("StoryFlags singleton initialized")

# Set a flag to true (or explicitly set to false)
func set_flag(flag_name: String, value: bool = true) -> void:
	if flag_name in flags:
		flags[flag_name] = value
		flag_changed.emit(flag_name, value)
		print("Flag set: ", flag_name, " = ", value)
	else:
		print("Warning: Flag '", flag_name, "' not found!")

# Get a flag's current value
func get_flag(flag_name: String) -> bool:
	if flag_name in flags:
		return flags[flag_name]
	else:
		print("Warning: Flag '", flag_name, "' not found!")
		return false

# Check if multiple flags are all true
func check_flags(required_flags: Array[String]) -> bool:
	for flag in required_flags:
		if not get_flag(flag):
			return false
	return true

# Save flags to dictionary (for save system)
func save_flags() -> Dictionary:
	return flags.duplicate()

# Load flags from dictionary (for save system)
func load_flags(saved_flags: Dictionary) -> void:
	flags = saved_flags.duplicate()
	print("Story flags loaded")
