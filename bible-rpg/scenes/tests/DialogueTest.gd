extends Node2D

var dialogue_box

func _ready():
	# Try to find the DialogueBox node (it might be named DialogueBox or Control)
	dialogue_box = get_node_or_null("DialogueBox")
	if not dialogue_box:
		dialogue_box = get_node_or_null("Control")
	
	if not dialogue_box:
		print("ERROR: Could not find DialogueBox node.")
		print("Please check: In the Scene panel, what is the name of the DialogueBox instance?")
		return
	
	# Load the test dialogue with choices
	var test_dialogue = load("res://resources/dialogue/test_choice_dialogue.tres")
	
	if not test_dialogue:
		print("ERROR: Could not load test_choice_dialogue.tres")
		return
	
	# Show it after a short delay (so scene can load)
	await get_tree().create_timer(0.5).timeout
	dialogue_box.show_dialogue(test_dialogue)
