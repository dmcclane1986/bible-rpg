extends Node

# Quest Manager Singleton (Autoload)
# Manages quest system for Version 1

var active_quests: Array = []
var completed_quest_ids: Array[String] = []

# Signal emitted when quest state changes
signal quest_started(quest_id: String)
signal quest_completed(quest_id: String)

func _ready() -> void:
	print("QuestManager singleton initialized")
	# Connect to story flags to check for available quests
	if StoryFlags:
		StoryFlags.flag_changed.connect(_on_flag_changed)

func _on_flag_changed(flag_name: String, value: bool) -> void:
	# When flags change, check if any quests should become available
	# Will be implemented in Phase 1
	pass

# Add a quest to active quests
func add_quest(quest) -> void:
	if not is_quest_active(quest.quest_id) and not is_quest_completed(quest.quest_id):
		active_quests.append(quest)
		quest_started.emit(quest.quest_id)
		print("Quest started: ", quest.quest_id)

# Complete a quest
func complete_quest(quest_id: String) -> void:
	for quest in active_quests:
		if quest.quest_id == quest_id:
			if quest.complete_flag != "" and StoryFlags:
				StoryFlags.set_flag(quest.complete_flag)
			active_quests.erase(quest)
			completed_quest_ids.append(quest_id)
			quest_completed.emit(quest_id)
			print("Quest completed: ", quest_id)
			return

# Check if quest is currently active
func is_quest_active(quest_id: String) -> bool:
	for quest in active_quests:
		if quest.quest_id == quest_id:
			return true
	return false

# Check if quest has been completed
func is_quest_completed(quest_id: String) -> bool:
	return quest_id in completed_quest_ids

# Get active quest by ID
func get_quest(quest_id: String):
	for quest in active_quests:
		if quest.quest_id == quest_id:
			return quest
	return null
