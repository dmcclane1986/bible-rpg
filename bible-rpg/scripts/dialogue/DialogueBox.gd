extends Control

# Dialogue Box UI Controller
# Handles displaying dialogue to the player

@onready var speaker_label: Label = $Panel/SpeakerLabel
@onready var text_label: RichTextLabel = $Panel/TextLabel
@onready var choice_container: VBoxContainer = $Panel/ChoiceContainer
@onready var continue_button: Button = $Panel/ContinueButton

var current_dialogue: Dialogue = null
var current_line_index: int = 0

signal dialogue_finished

func _ready() -> void:
	visible = false
	if continue_button:
		continue_button.pressed.connect(_on_continue_pressed)

# Show a dialogue
func show_dialogue(dialogue: Dialogue) -> void:
	if not can_show_dialogue(dialogue):
		return
	
	current_dialogue = dialogue
	current_line_index = 0
	visible = true
	
	# Hide choices initially
	if choice_container:
		choice_container.visible = false
	if continue_button:
		continue_button.visible = true
	
	_display_current_line()

# Check if dialogue can be shown based on flags
func can_show_dialogue(dialogue: Dialogue) -> bool:
	if not StoryFlags:
		return true
	
	if dialogue.required_flag != "":
		if not StoryFlags.get_flag(dialogue.required_flag):
			return false
	
	if dialogue.blocks_until_flag != "":
		if StoryFlags.get_flag(dialogue.blocks_until_flag):
			return false
	
	return true

# Display the current line
func _display_current_line() -> void:
	if not current_dialogue:
		return
	
	# Set speaker name
	if speaker_label:
		speaker_label.text = current_dialogue.speaker
	
	# Check if we've reached the end
	if current_line_index >= current_dialogue.lines.size():
		_handle_dialogue_end()
		return
	
	# Display current line
	if text_label:
		text_label.text = current_dialogue.lines[current_line_index]
	
	# Check if this is the last line and there are choices
	if current_line_index == current_dialogue.lines.size() - 1:
		if current_dialogue.choices.size() > 0:
			_show_choices()
			if continue_button:
				continue_button.visible = false

# Show choice buttons
func _show_choices() -> void:
	if not choice_container:
		return
	
	# Clear any existing choice buttons
	for child in choice_container.get_children():
		child.queue_free()
	
	# Make container visible
	choice_container.visible = true
	
	# Create a button for each choice
	for i in range(current_dialogue.choices.size()):
		var choice_text = current_dialogue.choices[i]
		var button = Button.new()
		button.text = choice_text
		button.pressed.connect(func(): _on_choice_selected(i))
		choice_container.add_child(button)

# Handle choice selection
func _on_choice_selected(choice_index: int) -> void:
	if not current_dialogue:
		return
	
	# Set the corresponding flag if it exists
	if choice_index < current_dialogue.choice_flags.size():
		var flag_name = current_dialogue.choice_flags[choice_index]
		if StoryFlags:
			StoryFlags.set_flag(flag_name)
	
	# Hide the dialogue
	_close_dialogue()

# Continue to next line
func _on_continue_pressed() -> void:
	current_line_index += 1
	_display_current_line()

# Handle end of dialogue
func _handle_dialogue_end() -> void:
	if current_dialogue.choices.size() == 0:
		_close_dialogue()

# Close dialogue box
func _close_dialogue() -> void:
	visible = false
	current_dialogue = null
	current_line_index = 0
	dialogue_finished.emit()
