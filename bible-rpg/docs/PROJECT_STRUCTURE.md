# Bible RPG - Godot Project Structure

## 📁 Recommended Folder Layout

```
bible-rpg/
├── project.godot                    # Godot project settings
├── project.godot.override           # User-specific overrides
│
├── scenes/                          # All scene files
│   ├── core/
│   │   ├── Player.tscn              # Player character scene
│   │   ├── Camera.tscn              # Camera scene (if separate)
│   │   └── UI/
│   │       ├── MainUI.tscn          # HUD overlay
│   │       ├── DialogueBox.tscn     # Dialogue UI
│   │       ├── QuestLog.tscn        # Quest display (optional for V1)
│   │       └── PauseMenu.tscn       # Pause/menu screen
│   │
│   ├── npcs/
│   │   ├── Adam.tscn                # Adam NPC scene
│   │   ├── Eve.tscn                 # Eve NPC scene
│   │   ├── AnimalBase.tscn          # Base animal template
│   │   ├── Lion.tscn                # Lion animal
│   │   ├── Eagle.tscn               # Eagle animal
│   │   ├── Deer.tscn                # Deer animal
│   │   └── Fish.tscn                # Fish animal
│   │
│   ├── world/
│   │   ├── GardenOfEden.tscn        # Main map scene
│   │   ├── TileMap.tscn             # Tilemap layer (if separate)
│   │   └── Objects/
│   │       ├── TreeOfKnowledge.tscn # Tree object
│   │       ├── Fruit.tscn           # Collectible fruit
│   │       └── GardenItem.tscn      # Base class for items
│   │
│   └── menus/
│       ├── MainMenu.tscn            # Title screen
│       ├── SaveLoadMenu.tscn        # Save/load menu
│       └── SettingsMenu.tscn        # Settings (optional)
│
├── scripts/                         # All GDScript files
│   ├── singletons/                  # Autoload scripts
│   │   ├── StoryFlags.gd            # Story flag manager
│   │   ├── QuestManager.gd          # Quest system
│   │   └── SaveSystem.gd            # Save/load handler
│   │
│   ├── player/
│   │   ├── Player.gd                # Player controller
│   │   └── PlayerStats.gd           # Player data (minimal)
│   │
│   ├── npcs/
│   │   ├── NPCBase.gd               # Base NPC class
│   │   ├── Adam.gd                  # Adam NPC script
│   │   ├── Eve.gd                   # Eve NPC script
│   │   ├── Animal.gd                # Animal NPC script
│   │   └── DialogueHandler.gd       # Dialogue display logic
│   │
│   ├── quests/
│   │   ├── Quest.gd                 # Quest resource class
│   │   ├── QuestData.gd             # Quest definitions (data)
│   │   └── QuestObjective.gd        # Objective tracker
│   │
│   ├── dialogue/
│   │   ├── Dialogue.gd              # Dialogue resource class
│   │   ├── DialogueData.gd          # Dialogue definitions
│   │   └── DialogueBox.gd           # Dialogue UI controller
│   │
│   ├── interactions/
│   │   ├── Interactable.gd          # Base interactable class
│   │   ├── Collectible.gd           # Collectible items
│   │   └── Examineable.gd           # Objects you can examine
│   │
│   ├── world/
│   │   ├── GardenOfEden.gd          # Main scene controller
│   │   ├── WorldStateManager.gd     # Handles visual changes
│   │   └── AreaTrigger.gd           # Triggers for events
│   │
│   └── ui/
│       ├── MainUI.gd                # HUD controller
│       ├── PauseMenu.gd             # Pause menu logic
│       └── SaveLoadUI.gd            # Save/load UI logic
│
├── resources/                       # Resource files
│   ├── quests/
│   │   ├── name_animals.tres        # Quest resource files
│   │   ├── gather_fruit.tres
│   │   └── deliver_warning.tres
│   │
│   ├── dialogue/
│   │   ├── adam_intro.tres          # Dialogue resource files
│   │   ├── adam_post_naming.tres
│   │   ├── eve_intro.tres
│   │   └── warning_choice.tres
│   │
│   └── data/
│       └── game_data.gd             # Centralized data definitions
│
├── assets/                          # Art and audio
│   ├── sprites/
│   │   ├── player/
│   │   │   ├── player_idle.png
│   │   │   ├── player_walk.png
│   │   │   └── player_animations/
│   │   ├── npcs/
│   │   │   ├── adam.png
│   │   │   ├── eve.png
│   │   │   └── animals/
│   │   │       ├── lion.png
│   │   │       ├── eagle.png
│   │   │       ├── deer.png
│   │   │       └── fish.png
│   │   └── items/
│   │       ├── fruit.png
│   │       └── collectibles/
│   │
│   ├── tilesets/
│   │   ├── garden_tileset.tres      # Godot tileset resource
│   │   ├── garden_tileset.png       # Tileset image
│   │   └── garden_autotile.png      # Autotile variant
│   │
│   ├── ui/
│   │   ├── dialogue_box.png
│   │   ├── button.png
│   │   └── cursor.png
│   │
│   └── audio/                       # Optional for V1
│       ├── music/
│       │   ├── garden_theme.ogg
│       │   └── garden_fall.ogg
│       └── sfx/
│           ├── footstep.ogg
│           ├── dialogue_chime.ogg
│           └── quest_complete.ogg
│
└── docs/                            # Documentation
    ├── DESIGN.md                    # This file
    ├── SYSTEMS.md                   # System designs
    ├── PROJECT_STRUCTURE.md         # This file
    └── ROADMAP.md                   # Development roadmap
```

---

## 🎮 Key Scenes

### Core Scenes

#### `scenes/core/Player.tscn`
- Player character with sprite and collision
- Player.gd script attached
- Animation player for walking/idle
- Interaction area (detects nearby interactables)

#### `scenes/world/GardenOfEden.tscn`
- Main game scene
- TileMap node for terrain
- NPCs as child nodes
- Player as child node
- Camera follows player
- WorldStateManager script for visual updates

### UI Scenes

#### `scenes/core/UI/MainUI.tscn`
- CanvasLayer (always on top)
- Dialogue box (initially hidden)
- Interaction prompt (hidden until near interactable)
- Quest indicator (optional for V1)

#### `scenes/core/UI/DialogueBox.tscn`
- Panel with text display
- Speaker name label
- Text label (supports RichTextLabel for formatting)
- Choice buttons (dynamically shown/hidden)
- Auto-advance or click-to-continue

---

## 🔧 Autoload Singletons

### Configure in Project Settings → Autoload

```
StoryFlags (singletons/StoryFlags.gd)
  → Singleton: true
  → Path: res://scripts/singletons/StoryFlags.gd

QuestManager (singletons/QuestManager.gd)
  → Singleton: true
  → Path: res://scripts/singletons/QuestManager.gd

SaveSystem (singletons/SaveSystem.gd)
  → Singleton: false (optional, can be helper class)
  → Path: res://scripts/singletons/SaveSystem.gd
```

---

## 📝 Script Architecture

### Base Classes (Inheritance Hierarchy)

```
Interactable (scripts/interactions/Interactable.gd)
    ↓
NPCBase (scripts/npcs/NPCBase.gd)
    ↓
    ├── Adam (scripts/npcs/Adam.gd)
    ├── Eve (scripts/npcs/Eve.gd)
    └── Animal (scripts/npcs/Animal.gd)

Interactable
    ↓
Collectible (scripts/interactions/Collectible.gd)
    ↓
    └── Fruit (scripts/interactions/Fruit.gd)
```

### Resource Classes

```
Resource
    ↓
    ├── Quest (scripts/quests/Quest.gd)
    ├── Dialogue (scripts/dialogue/Dialogue.gd)
    └── SaveData (scripts/singletons/SaveSystem.gd)
```

---

## 🎨 Asset Organization

### Sprite Sheets
- Character sprites: One sheet per character (idle + walk animation frames)
- Animal sprites: One sheet per animal type
- UI elements: One sheet for dialogue box, buttons, etc.

### Tileset Setup
- One tileset for Garden of Eden
- Multiple layers in TileMap:
  - Background (grass, ground)
  - Midground (bushes, flowers)
  - Foreground (trees, thorns - post-fall)
- Use Godot's TileSet editor to define collision shapes

---

## 🔌 Scene Communication

### Signal-Based Communication

```gdscript
# Player signals
signal interacted(interactable)

# NPC signals
signal dialogue_started(dialogue_id)
signal dialogue_ended()

# Quest signals
signal quest_started(quest_id)
signal quest_completed(quest_id)

# Story flags (optional signals)
signal flag_changed(flag_name, value)
```

### Access Patterns

```gdscript
# Access singletons
StoryFlags.set_flag("MET_ADAM")
QuestManager.add_quest(quest_resource)

# Access scene nodes
var player = get_node("/root/GardenOfEden/Player")
var dialogue_box = get_node("/root/MainUI/DialogueBox")

# Use signals instead of direct access when possible
```

---

## 📦 Export Settings (For Later)

### Desktop Export Presets
- Windows (.exe)
- Linux (.x86_64)
- macOS (.app)

### Settings to Configure
- Application name: "Bible RPG"
- Icon: Create game icon
- Compression: Default
- Embed PCK: Yes

---

## 🧪 Testing Structure

### Test Scenes (Optional for V1)
```
scenes/
└── tests/
    ├── TestDialogue.tscn            # Test dialogue system
    ├── TestQuests.tscn              # Test quest flow
    └── TestFlags.tscn               # Test flag system
```

---

## 📋 Project Settings Checklist

### Essential Settings
- [ ] Rendering → 2D → Pixel Snap: Enabled
- [ ] Display → Window → Size: 1280x720 (or desired resolution)
- [ ] Display → Window → Stretch → Mode: "viewport"
- [ ] Display → Window → Stretch → Aspect: "keep"
- [ ] Autoload: Add StoryFlags, QuestManager
- [ ] Input Map: Define inputs (move_up, move_down, move_left, move_right, interact, pause)

### Optional Settings
- [ ] Rendering → 2D → Filter: Nearest (for pixel art crispness)
- [ ] Application → Run → Main Scene: Set to GardenOfEden.tscn
- [ ] Localization: If planning multiple languages later

---

## 🎯 File Naming Conventions

### Scenes
- PascalCase: `Player.tscn`, `GardenOfEden.tscn`
- Descriptive names: `DialogueBox.tscn`, not `Dialog.tscn`

### Scripts
- Match scene name: `Player.gd` for `Player.tscn`
- Base classes: `NPCBase.gd`, `Interactable.gd`
- Resources: `Quest.gd`, `Dialogue.gd`

### Resources
- lowercase_with_underscores: `name_animals.tres`, `adam_intro.tres`
- Match IDs: Quest resource `name_animals.tres` has `quest_id = "name_animals"`

### Assets
- lowercase_with_underscores: `player_idle.png`, `garden_tileset.png`
- Group by type: `adam.png` in `npcs/` folder

---

This structure keeps everything organized, scalable, and easy to navigate as the project grows (even if Version 1 stays small).

