extends Resource
class_name Quest

# Quest Resource Class
# Stores quest data

@export var quest_id: String = ""
@export var title: String = ""
@export var description: String = ""
@export var start_flag: String = ""  # Flag that unlocks this quest
@export var complete_flag: String = ""  # Flag set when quest completes
@export var objective_type: String = "interact"  # "collect", "talk", "interact", "deliver"
@export var objective_target: String = ""  # ID of target
@export var quest_giver: String = ""  # NPC name who gives the quest

