# Bible RPG - System Design

## 🚩 Story Flag System

### Overview
Story flags are **boolean values** stored in a global singleton that control all game progression. This is the **only** progression system.

### Data Structure

```gdscript
# StoryFlags.gd (Autoload Singleton)
extends Node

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

func set_flag(flag_name: String, value: bool = true) -> void:
    if flag_name in flags:
        flags[flag_name] = value
        print("Flag set: ", flag_name, " = ", value)
    else:
        print("Warning: Flag '", flag_name, "' not found!")

func get_flag(flag_name: String) -> bool:
    if flag_name in flags:
        return flags[flag_name]
    else:
        print("Warning: Flag '", flag_name, "' not found!")
        return false

func check_flags(required_flags: Array[String]) -> bool:
    for flag in required_flags:
        if not get_flag(flag):
            return false
    return true

# Save/Load functions
func save_flags() -> Dictionary:
    return flags.duplicate()

func load_flags(saved_flags: Dictionary) -> void:
    flags = saved_flags.duplicate()
```

### Usage Examples

```gdscript
# Set a flag
StoryFlags.set_flag("MET_ADAM")

# Check a flag
if StoryFlags.get_flag("ANIMAL_NAMING_COMPLETE"):
    # Show next quest

# Check multiple flags
if StoryFlags.check_flags(["MET_ADAM", "MET_EVE"]):
    # Unlock dialogue option
```

### Flag Naming Convention
- UPPERCASE_WITH_UNDERSCORES
- Descriptive names: `[EVENT]_[STATE]` (e.g., `CREATION_DAY_1_DONE`)
- Boolean meaning: `true` = event occurred / state achieved
- Negative flags avoided (use positive states)

---

## 📋 Quest System

### Data Structure

```gdscript
# Quest.gd (Resource)
extends Resource
class_name Quest

@export var quest_id: String
@export var title: String
@export var description: String
@export var start_flag: String  # Flag that unlocks this quest
@export var complete_flag: String  # Flag set when quest completes
@export var objective_type: String  # "collect", "talk", "interact", "deliver"
@export var objective_target: String  # ID of target (NPC name, item name, etc.)
@export var quest_giver: String  # NPC who gives the quest (optional)
```

### Example Quest Data

```gdscript
# Example quest: Name the Animals
# quest_id: "name_animals"
# title: "Name the Animals"
# description: "Help Adam name all the animals in the garden"
# start_flag: "MET_ADAM"
# complete_flag: "ANIMAL_NAMING_COMPLETE"
# objective_type: "interact"
# objective_target: "animal_lion,animal_eagle,animal_deer,animal_fish"
# quest_giver: "Adam"
```

### Quest Manager

```gdscript
# QuestManager.gd (Autoload Singleton)
extends Node

var active_quests: Array[Quest] = []
var completed_quests: Array[String] = []

func add_quest(quest: Quest) -> void:
    if not is_quest_active(quest.quest_id) and not is_quest_completed(quest.quest_id):
        active_quests.append(quest)
        print("Quest started: ", quest.title)

func complete_quest(quest_id: String) -> void:
    for quest in active_quests:
        if quest.quest_id == quest_id:
            StoryFlags.set_flag(quest.complete_flag)
            active_quests.erase(quest)
            completed_quests.append(quest_id)
            print("Quest completed: ", quest.title)
            return

func is_quest_active(quest_id: String) -> bool:
    for quest in active_quests:
        if quest.quest_id == quest_id:
            return true
    return false

func is_quest_completed(quest_id: String) -> bool:
    return quest_id in completed_quests

func get_quest(quest_id: String) -> Quest:
    for quest in active_quests:
        if quest.quest_id == quest_id:
            return quest
    return null

# Check if quest should be available based on start_flag
func check_available_quests() -> void:
    # This would be called when flags change
    # Iterate through all quest definitions and check start_flags
    pass
```

### Quest Flow

1. **Quest Available**: Story flag `start_flag` becomes `true`
2. **Quest Offered**: NPC offers quest (dialogue checks flag)
3. **Quest Accepted**: Player accepts (quest added to `active_quests`)
4. **Objective Progress**: Player interacts with targets
5. **Quest Complete**: Objective met → set `complete_flag` → quest removed from active

### Example Quests for Version 1

#### Quest 1: Name the Animals
- **Start**: `MET_ADAM` = true
- **Objective**: Interact with 4 animals (lion, eagle, deer, fish)
- **Complete**: `ANIMAL_NAMING_COMPLETE` = true
- **Steps**: Each animal sets individual flag (`NAMED_LION`, etc.)

#### Quest 2: Gather Fruit (Optional)
- **Start**: `ANIMAL_NAMING_COMPLETE` = true
- **Objective**: Collect 3 fruit items
- **Complete**: `FRUIT_GATHERED` = true

#### Quest 3: Deliver Warning (Choice-Based)
- **Start**: `WARNING_GIVEN` = true (after dialogue choice)
- **Objective**: Talk to Eve
- **Complete**: `WARNING_DELIVERED` = true
- **Alternative**: If `WARNING_IGNORED`, this quest doesn't appear

---

## 💬 Dialogue System

### Data Structure

```gdscript
# Dialogue.gd (Resource)
extends Resource
class_name Dialogue

@export var dialogue_id: String
@export var speaker: String  # NPC name
@export var lines: Array[String]  # Sequential dialogue lines
@export var choices: Array[String] = []  # Optional player choices
@export var choice_flags: Array[String] = []  # Flags set by each choice
@export var required_flag: String = ""  # Flag needed to see this dialogue
@export var blocks_until_flag: String = ""  # Dialogue hidden until this flag
```

### Dialogue Manager

```gdscript
# DialogueManager.gd (Helper, not singleton)
# Handles displaying dialogue and choices

func show_dialogue(dialogue: Dialogue) -> void:
    # Display speaker name
    # Display lines sequentially (player advances)
    # If choices exist, show choice buttons
    # When choice selected, set corresponding flag
    # Close dialogue box
    pass

func can_show_dialogue(dialogue: Dialogue) -> bool:
    if dialogue.required_flag != "":
        if not StoryFlags.get_flag(dialogue.required_flag):
            return false
    if dialogue.blocks_until_flag != "":
        if StoryFlags.get_flag(dialogue.blocks_until_flag):
            return false
    return true
```

### Example Dialogue Flow

```gdscript
# Adam's Introduction Dialogue
# dialogue_id: "adam_intro"
# speaker: "Adam"
# lines: ["Welcome to the garden!", "Can you help me name these animals?"]
# required_flag: "MET_ADAM"  # Set when player first talks to Adam

# Adam's Post-Naming Dialogue
# dialogue_id: "adam_post_naming"
# speaker: "Adam"
# lines: ["Thank you for helping!", "The animals are now named."]
# required_flag: "ANIMAL_NAMING_COMPLETE"

# Warning Choice Dialogue
# dialogue_id: "warning_choice"
# speaker: "Player Thought"
# lines: ["Should I warn them about the tree?"]
# choices: ["Yes, warn them", "No, say nothing"]
# choice_flags: ["WARNING_GIVEN", "WARNING_IGNORED"]
# required_flag: "ANIMAL_NAMING_COMPLETE"
```

### Dialogue Branching Logic

```
Start Dialogue
    ↓
Check required_flag (if exists)
    ↓ (if true or no flag required)
Display lines sequentially
    ↓
If choices exist:
    Display choice buttons
    Player selects choice
    Set corresponding flag from choice_flags
    Close dialogue
    ↓
If no choices:
    Close dialogue after last line
```

---

## 🎯 Interaction System

### Interaction Types

1. **Talk**: Initiate dialogue with NPC
2. **Examine**: Read description of object/area
3. **Collect**: Pick up quest item
4. **Use**: Use item on target (if needed)

### Interaction Detection

```gdscript
# Player script detects interactable objects
# When near NPC/item, show "Press E to interact" prompt
# On input, check interaction type and trigger appropriate system
```

### Example Interaction Flow

```
Player approaches Animal
    ↓
Show "Press E to Name" prompt
    ↓
Player presses E
    ↓
Check quest: Is "name_animals" active?
    ↓
If yes: Set flag (e.g., NAMED_LION = true)
    Check: Are all animals named?
        If yes: Set ANIMAL_NAMING_COMPLETE = true
    Show dialogue: "You named the Lion"
    ↓
If no: Show description: "A majestic lion roams the garden"
```

---

## 🌍 World State System

### Visual Changes Based on Flags

```gdscript
# WorldStateManager.gd (Singleton or scene script)
extends Node

func update_world_visuals() -> void:
    if StoryFlags.get_flag("FALL_OCCURRED"):
        # Change tilemap layers (add thorns)
        # Adjust color modulation (darker palette)
        # Update NPC dialogue/sprites
        # Change background music (if implemented)
        pass
```

### Tilemap Changes

- Use multiple tilemap layers (pre-fall, post-fall)
- Show/hide layers based on flags
- Or use tilemap modulators to change colors

### Example Implementation

```gdscript
# In Garden scene script
func _ready() -> void:
    check_world_state()

func check_world_state() -> void:
    if StoryFlags.get_flag("FALL_OCCURRED"):
        # Show thorns layer
        $ThornsLayer.visible = true
        # Darken color modulation
        $MainLayer.modulate = Color(0.7, 0.7, 0.7, 1.0)
        # Update NPC sprites (sad expressions)
        $Adam/Sprite.modulate = Color(0.8, 0.8, 0.9, 1.0)
```

---

## 💾 Save/Load System

### Save Data Structure

```gdscript
# SaveData.gd (Resource)
extends Resource
class_name SaveData

var story_flags: Dictionary
var player_position: Vector2
var active_quest_ids: Array[String]
var completed_quest_ids: Array[String]
var save_slot: int
var save_timestamp: int
```

### Save/Load Functions

```gdscript
# SaveSystem.gd (Helper functions)
extends Node

const SAVE_PATH = "user://save_game_%d.save"

func save_game(slot: int) -> void:
    var save_data = SaveData.new()
    save_data.story_flags = StoryFlags.save_flags()
    save_data.player_position = get_player_position()
    save_data.active_quest_ids = get_active_quest_ids()
    save_data.completed_quest_ids = get_completed_quest_ids()
    save_data.save_slot = slot
    save_data.save_timestamp = Time.get_unix_time_from_system()
    
    var file = FileAccess.open(SAVE_PATH % slot, FileAccess.WRITE)
    if file:
        file.store_var(save_data)
        file.close()
        print("Game saved to slot ", slot)

func load_game(slot: int) -> bool:
    var file = FileAccess.open(SAVE_PATH % slot, FileAccess.READ)
    if file:
        var save_data = file.get_var()
        file.close()
        
        StoryFlags.load_flags(save_data.story_flags)
        restore_player_position(save_data.player_position)
        restore_quests(save_data.active_quest_ids, save_data.completed_quest_ids)
        print("Game loaded from slot ", slot)
        return true
    return false
```

---

## 🔧 System Integration

### How Systems Work Together

```
Story Flags (Core State)
    ↓
Quests (Check flags to start, set flags when complete)
    ↓
Dialogue (Check flags for availability, set flags from choices)
    ↓
World State (Read flags to update visuals)
    ↓
Save System (Store all flags)
```

### Example: Complete Quest Flow

```
1. Player talks to Adam
   → Dialogue checks: MET_ADAM flag
   → If false, show intro dialogue, set MET_ADAM = true

2. Adam offers quest
   → Quest checks: start_flag = "MET_ADAM"
   → Quest becomes available
   → Player accepts, quest added to active_quests

3. Player interacts with animal
   → Interaction checks: Is "name_animals" quest active?
   → If yes, set NAMED_LION = true
   → Check: All animals named? → Set ANIMAL_NAMING_COMPLETE = true

4. Quest complete
   → Set complete_flag = "ANIMAL_NAMING_COMPLETE"
   → Quest removed from active_quests
   → New dialogue/quests become available (check their start_flags)
```

