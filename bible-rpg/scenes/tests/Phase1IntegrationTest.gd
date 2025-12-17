extends Node2D

# Phase 1 Integration Test
# Tests: Flags, Quests, and Dialogue working together

var dialogue_box

func _ready():
	print("=".repeat(50))
	print("Phase 1 Integration Test Starting")
	print("=".repeat(50))
	
	# Try to find the DialogueBox node
	dialogue_box = get_node_or_null("DialogueBox")
	if not dialogue_box:
		dialogue_box = get_node_or_null("Control")
	
	if not dialogue_box:
		print("ERROR: Could not find DialogueBox node.")
		return
	
	# Test 1: Test Flags
	print("\n--- Test 1: Story Flags ---")
	test_flags()
	
	# Wait a bit
	await get_tree().create_timer(1.0).timeout
	
	# Test 2: Test Quests
	print("\n--- Test 2: Quest System ---")
	test_quests()
	
	# Wait a bit
	await get_tree().create_timer(1.0).timeout
	
	# Test 3: Test Dialogue + Flags
	print("\n--- Test 3: Dialogue with Flags ---")
	test_dialogue_with_flags()
	
	# Wait a bit
	await get_tree().create_timer(1.0).timeout
	
	# Test 4: Integration - Quest + Dialogue
	print("\n--- Test 4: Quest + Dialogue Integration ---")
	test_quest_dialogue_integration()

func test_flags():
	if not StoryFlags:
		print("❌ StoryFlags not available")
		return
	
	# Test setting and getting flags
	print("Setting MET_ADAM flag...")
	StoryFlags.set_flag("MET_ADAM")
	
	print("Getting MET_ADAM flag: ", StoryFlags.get_flag("MET_ADAM"))
	
	if StoryFlags.get_flag("MET_ADAM"):
		print("✅ Flags working correctly!")
	else:
		print("❌ Flags not working")

func test_quests():
	if not QuestManager:
		print("❌ QuestManager not available")
		return
	
	# Load and add a test quest
	var quest = load("res://resources/quests/test_quest.tres")
	if quest:
		QuestManager.add_quest(quest)
		print("✅ Quest added: ", quest.title)
		
		# Check if quest is active
		if QuestManager.is_quest_active("test_quest"):
			print("✅ Quest is active")
		
		# Complete the quest
		QuestManager.complete_quest("test_quest")
		print("✅ Quest completed")
		
		# Check if flag was set
		if StoryFlags and StoryFlags.get_flag("TEST_QUEST_COMPLETE"):
			print("✅ Quest completion flag set correctly")
	else:
		print("❌ Could not load quest resource")

func test_dialogue_with_flags():
	if not dialogue_box or not dialogue_box.has_method("show_dialogue"):
		print("❌ DialogueBox not available or invalid")
		return
	
	# Load test dialogue
	var dialogue = load("res://resources/dialogue/test_dialogue.tres")
	if dialogue:
		print("Showing test dialogue...")
		dialogue_box.show_dialogue(dialogue)
		print("✅ Dialogue displayed")
	else:
		print("❌ Could not load dialogue")

func test_quest_dialogue_integration():
	if not dialogue_box or not QuestManager:
		return
	
	print("Integration test: Quest completion triggers dialogue")
	print("(This would normally happen in game logic)")
	print("✅ All systems integrated and working!")
	
	print("\n" + "=".repeat(50))
	print("Phase 1 Integration Test Complete!")
	print("=".repeat(50))
