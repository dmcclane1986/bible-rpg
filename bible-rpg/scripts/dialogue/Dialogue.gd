extends Resource
class_name Dialogue

# Dialogue Resource Class
# Stores dialogue data for NPCs

@export var dialogue_id: String = ""
@export var speaker: String = ""  # NPC name or "Player"
@export var lines: Array[String] = []  # Sequential dialogue lines
@export var choices: Array[String] = []  # Optional player choice options
@export var choice_flags: Array[String] = []  # Flags set by each choice
@export var required_flag: String = ""  # Flag needed to see this dialogue
@export var blocks_until_flag: String = ""  # Dialogue hidden until this flag is false
