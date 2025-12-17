extends Node2D

func _ready():
	print("=".repeat(50))
	print("Phase 0 Test Scene Running")
	print("=".repeat(50))
	
	# Test StoryFlags singleton
	if StoryFlags:
		print("✅ StoryFlags loaded successfully")
		StoryFlags.set_flag("MET_ADAM")  # Test setting a flag
		print("Test flag value: ", StoryFlags.get_flag("MET_ADAM"))
	else:
		print("❌ StoryFlags NOT loaded - check Autoload settings!")
	
	# Test QuestManager singleton
	if QuestManager:
		print("✅ QuestManager loaded successfully")
	else:
		print("❌ QuestManager NOT loaded - check Autoload settings!")
	
	print("=".repeat(50))
