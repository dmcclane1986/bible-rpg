# Bible RPG - Code Examples

This document contains practical GDScript examples for the core systems. Use these as reference when implementing.

---

## 🚩 Story Flags - Complete Implementation

### StoryFlags.gd (Autoload Singleton)

```gdscript
extends Node

# Dictionary of all story flags for Version 1
var flags: Dictionary = {
    # Creation flags
    "CREATION_DAY_1_DONE": false,
    "CREATION_DAY_2_DONE": false,
    "CREATION_DAY_3_DONE": false,
    "CREATION_DAY_4_DONE": false,
    "CREATION_DAY_5_DONE": false,
    "CREATION_DAY_6_DONE": false,
    "CREATION_DAY_7_DONE": false,
    
    # Garden of Eden flags
    "ENTERED_GARDEN": false,
    "MET_ADAM": false,
    "MET_EVE": false,
    
    # Animal naming quest
    "ANIMAL_NAMING_STARTED": false,
    "NAMED_LION": false,
    "NAMED_EAGLE": false,
    "NAMED_DEER": false,
    "NAMED_FISH": false,
    "ANIMAL_NAMING_COMPLETE": false,
    
    # The Fall sequence
    "WARNING_GIVEN": false,
    "WARNING_IGNORED": false,
    "FALL_OCCURRED": false,
    "LEFT_GARDEN": false,
}

# Signal emitted when a flag changes (useful for UI updates)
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

# Check if any of the flags is true
func check_any_flag(flag_options: Array[String]) -> bool:
    for flag in flag_options:
        if get_flag(flag):
            return true
    return false

# Save flags to dictionary (for save system)
func save_flags() -> Dictionary:
    return flags.duplicate()

# Load flags from dictionary (for save system)
func load_flags(saved_flags: Dictionary) -> void:
    flags = saved_flags.duplicate()
    print("Story flags loaded")
```

### Usage Examples

```gdscript
# In any script, access the singleton:

# Set a flag
StoryFlags.set_flag("MET_ADAM")

# Set flag to false
StoryFlags.set_flag("WARNING_GIVEN", false)

# Check a flag
if StoryFlags.get_flag("ANIMAL_NAMING_COMPLETE"):
    print("Animals have been named!")

# Check multiple flags (all must be true)
if StoryFlags.check_flags(["MET_ADAM", "MET_EVE"]):
    print("Met both Adam and Eve")

# Check any flag (at least one must be true)
if StoryFlags.check_any_flag(["WARNING_GIVEN", "WARNING_IGNORED"]):
    print("Player made a choice about the warning")

# Connect to flag change signal
func _ready():
    StoryFlags.flag_changed.connect(_on_flag_changed)

func _on_flag_changed(flag_name: String, value: bool):
    if flag_name == "FALL_OCCURRED" and value:
        update_world_visuals()
```

---

## 📋 Quest System - Complete Implementation

### Quest.gd (Resource)

```gdscript
extends Resource
class_name Quest

@export var quest_id: String = ""
@export var title: String = ""
@export var description: String = ""
@export var start_flag: String = ""  # Flag that unlocks this quest
@export var complete_flag: String = ""  # Flag set when quest completes
@export var objective_type: String = "interact"  # "collect", "talk", "interact", "deliver"
@export var objective_target: String = ""  # ID of target (comma-separated if multiple)
@export var quest_giver: String = ""  # NPC name who gives the quest
```

### QuestManager.gd (Autoload Singleton)

```gdscript
extends Node

var active_quests: Array[Quest] = []
var completed_quest_ids: Array[String] = []

# Signal emitted when quest state changes
signal quest_started(quest: Quest)
signal quest_completed(quest_id: String)

func _ready() -> void:
    print("QuestManager singleton initialized")
    # Connect to story flags to check for available quests
    StoryFlags.flag_changed.connect(_on_flag_changed)

func _on_flag_changed(flag_name: String, value: bool) -> void:
    # When flags change, check if any quests should become available
    check_available_quests()

# Add a quest to active quests
func add_quest(quest: Quest) -> void:
    if not is_quest_active(quest.quest_id) and not is_quest_completed(quest.quest_id):
        active_quests.append(quest)
        quest_started.emit(quest)
        print("Quest started: ", quest.title)

# Complete a quest
func complete_quest(quest_id: String) -> void:
    for quest in active_quests:
        if quest.quest_id == quest_id:
            StoryFlags.set_flag(quest.complete_flag)
            active_quests.erase(quest)
            completed_quest_ids.append(quest_id)
            quest_completed.emit(quest_id)
            print("Quest completed: ", quest.title)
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
func get_quest(quest_id: String) -> Quest:
    for quest in active_quests:
        if quest.quest_id == quest_id:
            return quest
    return null

# Check which quests should be available based on start flags
func check_available_quests() -> void:
    # This would iterate through all quest definitions
    # For now, this is called manually when needed
    pass

# Check if a quest can be started (start_flag is true)
func can_start_quest(quest: Quest) -> bool:
    if quest.start_flag == "":
        return true
    return StoryFlags.get_flag(quest.start_flag)

# Save quest state (for save system)
func save_quests() -> Dictionary:
    return {
        "active_quest_ids": active_quests.map(func(q): return q.quest_id),
        "completed_quest_ids": completed_quest_ids
    }

# Load quest state (for save system)
func load_quests(saved_data: Dictionary) -> void:
    completed_quest_ids = saved_data.get("completed_quest_ids", [])
    # Note: Active quests should be restored by re-checking quest definitions
    # based on current story flags
    print("Quest state loaded")
```

### Example Quest Resource Creation (in Editor)

```gdscript
# Create a new Quest resource in Godot editor
# Or create programmatically:

var name_animals_quest = Quest.new()
name_animals_quest.quest_id = "name_animals"
name_animals_quest.title = "Name the Animals"
name_animals_quest.description = "Help Adam name all the animals in the garden"
name_animals_quest.start_flag = "MET_ADAM"
name_animals_quest.complete_flag = "ANIMAL_NAMING_COMPLETE"
name_animals_quest.objective_type = "interact"
name_animals_quest.objective_target = "lion,eagle,deer,fish"
name_animals_quest.quest_giver = "Adam"

# Save as .tres file, or load programmatically when needed
```

---

## 💬 Dialogue System - Complete Implementation

### Dialogue.gd (Resource)

```gdscript
extends Resource
class_name Dialogue

@export var dialogue_id: String = ""
@export var speaker: String = ""  # NPC name or "Player"
@export var lines: Array[String] = []  # Sequential dialogue lines
@export var choices: Array[String] = []  # Optional player choice options
@export var choice_flags: Array[String] = []  # Flags set by each choice (must match choices count)
@export var required_flag: String = ""  # Flag needed to see this dialogue
@export var blocks_until_flag: String = ""  # Dialogue hidden until this flag is false
```

### DialogueBox.gd (Script attached to DialogueBox scene)

```gdscript
extends Control

@onready var speaker_label: Label = $Panel/SpeakerLabel
@onready var text_label: RichTextLabel = $Panel/TextLabel
@onready var choice_container: VBoxContainer = $Panel/ChoiceContainer
@onready var continue_button: Button = $Panel/ContinueButton

var current_dialogue: Dialogue = null
var current_line_index: int = 0

signal dialogue_finished

func _ready() -> void:
    visible = false
    continue_button.pressed.connect(_on_continue_pressed)

# Show a dialogue
func show_dialogue(dialogue: Dialogue) -> void:
    if not can_show_dialogue(dialogue):
        return
    
    current_dialogue = dialogue
    current_line_index = 0
    visible = true
    
    # Hide choices initially
    choice_container.visible = false
    continue_button.visible = true
    
    _display_current_line()

# Check if dialogue can be shown based on flags
func can_show_dialogue(dialogue: Dialogue) -> bool:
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
    speaker_label.text = current_dialogue.speaker
    
    # Check if we've reached the end
    if current_line_index >= current_dialogue.lines.size():
        _handle_dialogue_end()
        return
    
    # Display current line
    text_label.text = current_dialogue.lines[current_line_index]
    
    # Check if this is the last line and there are choices
    if current_line_index == current_dialogue.lines.size() - 1:
        if current_dialogue.choices.size() > 0:
            _show_choices()
            continue_button.visible = false

# Show choice buttons
func _show_choices() -> void:
    choice_container.visible = true
    
    # Clear existing choice buttons
    for child in choice_container.get_children():
        child.queue_free()
    
    # Create buttons for each choice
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
    
    # Set the corresponding flag
    if choice_index < current_dialogue.choice_flags.size():
        var flag_name = current_dialogue.choice_flags[choice_index]
        StoryFlags.set_flag(flag_name)
    
    # Hide dialogue
    _close_dialogue()

# Continue to next line
func _on_continue_pressed() -> void:
    current_line_index += 1
    _display_current_line()

# Handle end of dialogue
func _handle_dialogue_end() -> void:
    # If no choices, close dialogue
    if current_dialogue.choices.size() == 0:
        _close_dialogue()

# Close dialogue box
func _close_dialogue() -> void:
    visible = false
    current_dialogue = null
    current_line_index = 0
    dialogue_finished.emit()

# Example: Show dialogue from another script
func example_usage() -> void:
    var dialogue = Dialogue.new()
    dialogue.speaker = "Adam"
    dialogue.lines = ["Welcome to the garden!", "Can you help me?"]
    dialogue.required_flag = "MET_ADAM"
    
    show_dialogue(dialogue)
```

### Example Dialogue with Choices

```gdscript
# Create dialogue with choices
var warning_dialogue = Dialogue.new()
warning_dialogue.dialogue_id = "warning_choice"
warning_dialogue.speaker = "Player"
warning_dialogue.lines = ["Should I warn them about the tree?"]
warning_dialogue.choices = ["Yes, warn them", "No, say nothing"]
warning_dialogue.choice_flags = ["WARNING_GIVEN", "WARNING_IGNORED"]
warning_dialogue.required_flag = "ANIMAL_NAMING_COMPLETE"
```

---

## 🎮 NPC Base Class - Complete Implementation

### NPCBase.gd

```gdscript
extends CharacterBody2D
class_name NPCBase

@export var npc_name: String = "NPC"
@export var dialogue_id: String = ""  # Default dialogue to show
@export var interaction_range: float = 50.0

@onready var interaction_area: Area2D = $InteractionArea
@onready var sprite: Sprite2D = $Sprite2D
@onready var dialogue_box = get_node("/root/GardenOfEden/UI/DialogueBox")

var player_in_range: bool = false
var player_node: Node2D = null

signal dialogue_started

func _ready() -> void:
    # Set up interaction area
    if interaction_area:
        interaction_area.body_entered.connect(_on_player_entered)
        interaction_area.body_exited.connect(_on_player_exited)
        var shape = interaction_area.get_node_or_null("CollisionShape2D")
        if shape:
            var circle_shape = CircleShape2D.new()
            circle_shape.radius = interaction_range
            shape.shape = circle_shape

func _on_player_entered(body: Node2D) -> void:
    if body.is_in_group("player"):
        player_in_range = true
        player_node = body
        # Show interaction prompt (implement in player or UI)

func _on_player_exited(body: Node2D) -> void:
    if body.is_in_group("player"):
        player_in_range = false
        player_node = null
        # Hide interaction prompt

# Called when player interacts (E key pressed near NPC)
func interact() -> void:
    if not player_in_range:
        return
    
    var dialogue = _get_current_dialogue()
    if dialogue:
        dialogue_box.show_dialogue(dialogue)
        dialogue_started.emit()

# Override this in child classes to return appropriate dialogue
func _get_current_dialogue() -> Dialogue:
    # Check flags to determine which dialogue to show
    # Example logic:
    if StoryFlags.get_flag("MET_ADAM") and not StoryFlags.get_flag("ANIMAL_NAMING_COMPLETE"):
        return load("res://resources/dialogue/adam_post_intro.tres")
    elif StoryFlags.get_flag("ANIMAL_NAMING_COMPLETE"):
        return load("res://resources/dialogue/adam_post_naming.tres")
    else:
        return load("res://resources/dialogue/adam_intro.tres")
```

### Adam.gd (Inherits from NPCBase)

```gdscript
extends NPCBase

func _ready() -> void:
    super._ready()
    npc_name = "Adam"
    dialogue_id = "adam_intro"

func _get_current_dialogue() -> Dialogue:
    # Adam's dialogue logic
    if not StoryFlags.get_flag("MET_ADAM"):
        StoryFlags.set_flag("MET_ADAM")
        # Offer quest when first meeting
        _offer_quest()
        return load("res://resources/dialogue/adam_intro.tres")
    elif not StoryFlags.get_flag("ANIMAL_NAMING_COMPLETE"):
        return load("res://resources/dialogue/adam_reminder.tres")
    else:
        return load("res://resources/dialogue/adam_post_naming.tres")

func _offer_quest() -> void:
    # Load and start the name_animals quest
    var quest = load("res://resources/quests/name_animals.tres")
    if QuestManager.can_start_quest(quest):
        QuestManager.add_quest(quest)
```

---

## 🎯 Player Controller - Basic Implementation

### Player.gd

```gdscript
extends CharacterBody2D

const SPEED = 200.0
const INTERACTION_RANGE = 50.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var interaction_area: Area2D = $InteractionArea
@onready var interaction_prompt: Label = $InteractionPrompt

var interactable_npc: NPCBase = null

func _ready() -> void:
    add_to_group("player")
    
    # Set up interaction area
    if interaction_area:
        interaction_area.body_entered.connect(_on_npc_entered)
        interaction_area.body_exited.connect(_on_npc_exited)
    
    interaction_prompt.visible = false

func _physics_process(delta: float) -> void:
    # Get input direction
    var direction = Vector2.ZERO
    if Input.is_action_pressed("move_up"):
        direction.y -= 1
    if Input.is_action_pressed("move_down"):
        direction.y += 1
    if Input.is_action_pressed("move_left"):
        direction.x -= 1
    if Input.is_action_pressed("move_right"):
        direction.x += 1
    
    # Normalize diagonal movement
    direction = direction.normalized()
    
    # Apply movement
    velocity = direction * SPEED
    move_and_slide()
    
    # Handle interaction input
    if Input.is_action_just_pressed("interact"):
        _try_interact()
    
    # Update sprite direction
    if direction.x != 0:
        sprite.flip_h = direction.x < 0

func _on_npc_entered(body: Node2D) -> void:
    if body is NPCBase:
        interactable_npc = body
        interaction_prompt.visible = true
        interaction_prompt.text = "Press E to talk"

func _on_npc_exited(body: Node2D) -> void:
    if body == interactable_npc:
        interactable_npc = null
        interaction_prompt.visible = false

func _try_interact() -> void:
    if interactable_npc:
        interactable_npc.interact()
```

---

## 🌍 World State Manager - Implementation

### WorldStateManager.gd (Attached to Garden scene)

```gdscript
extends Node

@onready var pre_fall_layer: TileMap = $PreFallLayer
@onready var post_fall_layer: TileMap = $PostFallLayer
@onready var main_layer: Node2D = $MainLayer
@onready var adam: Node2D = $NPCs/Adam
@onready var eve: Node2D = $NPCs/Eve

func _ready() -> void:
    check_world_state()
    # Listen for fall flag
    StoryFlags.flag_changed.connect(_on_flag_changed)

func _on_flag_changed(flag_name: String, value: bool) -> void:
    if flag_name == "FALL_OCCURRED" and value:
        update_world_visuals()

func check_world_state() -> void:
    if StoryFlags.get_flag("FALL_OCCURRED"):
        update_world_visuals()

func update_world_visuals() -> void:
    # Hide pre-fall layer, show post-fall layer
    if pre_fall_layer:
        pre_fall_layer.visible = false
    if post_fall_layer:
        post_fall_layer.visible = true
    
    # Darken color modulation
    if main_layer:
        main_layer.modulate = Color(0.7, 0.7, 0.7, 1.0)
    
    # Update NPC sprites (sad expressions)
    if adam:
        var adam_sprite = adam.get_node_or_null("Sprite2D")
        if adam_sprite:
            adam_sprite.modulate = Color(0.8, 0.8, 0.9, 1.0)
    
    if eve:
        var eve_sprite = eve.get_node_or_null("Sprite2D")
        if eve_sprite:
            eve_sprite.modulate = Color(0.8, 0.8, 0.9, 1.0)
    
    print("World visuals updated: Post-Fall state")
```

---

## 💾 Save System - Basic Implementation

### SaveSystem.gd (Helper functions)

```gdscript
extends Node

const SAVE_PATH_PREFIX = "user://save_game_"

# Save game to slot
func save_game(slot: int) -> bool:
    var save_data = {
        "version": "1.0",
        "timestamp": Time.get_unix_time_from_system(),
        "story_flags": StoryFlags.save_flags(),
        "player_position": Vector2.ZERO,  # Get from player node
        "active_quest_ids": QuestManager.save_quests().get("active_quest_ids", []),
        "completed_quest_ids": QuestManager.save_quests().get("completed_quest_ids", [])
    }
    
    # Get player position
    var player = get_tree().get_first_node_in_group("player")
    if player:
        save_data["player_position"] = player.global_position
    
    var file = FileAccess.open(SAVE_PATH_PREFIX + str(slot) + ".save", FileAccess.WRITE)
    if file:
        file.store_var(save_data)
        file.close()
        print("Game saved to slot ", slot)
        return true
    else:
        print("Error: Could not save game to slot ", slot)
        return false

# Load game from slot
func load_game(slot: int) -> bool:
    var file = FileAccess.open(SAVE_PATH_PREFIX + str(slot) + ".save", FileAccess.READ)
    if file:
        var save_data = file.get_var()
        file.close()
        
        # Restore story flags
        StoryFlags.load_flags(save_data.get("story_flags", {}))
        
        # Restore quest state
        QuestManager.load_quests(save_data)
        
        # Restore player position
        var player = get_tree().get_first_node_in_group("player")
        if player and save_data.has("player_position"):
            player.global_position = save_data["player_position"]
        
        print("Game loaded from slot ", slot)
        return true
    else:
        print("Error: Could not load game from slot ", slot)
        return false

# Check if save slot exists
func save_exists(slot: int) -> bool:
    return FileAccess.file_exists(SAVE_PATH_PREFIX + str(slot) + ".save")
```

---

These examples provide complete, working code that you can use as reference when building the game. Adapt them to fit your specific needs!

