# Testing the DialogueBox - Quick Guide

## Step 1: Create a Test Dialogue Resource

1. In Godot, go to **File → New Resource**
2. In the "Create New Resource" dialog, search for **Dialogue**
3. Select **Dialogue** and click **Create**
4. In the Inspector, set these properties:
   - **Dialogue Id**: `test_dialogue`
   - **Speaker**: `Adam`
   - **Lines**: 
     - Click the array dropdown, set size to 2
     - Line 0: `Hello! This is a test dialogue.`
     - Line 1: `It should display in the dialogue box at the bottom of the screen.`
   - **Choices**: Leave empty for now (we'll test choices later)
   - **Required Flag**: Leave empty
5. **Save**: Click the floppy disk icon (or File → Save)
6. Save as: `resources/dialogue/test_dialogue.tres`

## Step 2: Create a Test Scene

1. **File → New Scene**
2. Add a **Node2D** as root (rename to `DialogueTest`)
3. Save as: `scenes/tests/DialogueTest.tscn` (create the `tests` folder if needed)

## Step 3: Add DialogueBox to the Scene

1. In the DialogueTest scene, select the root Node2D
2. Click **+** to add child
3. Click **Instantiate Child Scene** (icon looks like a chain link)
4. Navigate to `scenes/core/UI/DialogueBox.tscn`
5. Select it and click **Open**
6. The DialogueBox should appear in the scene tree

## Step 4: Add Test Script

1. Select the root **DialogueTest** node
2. Click **Attach Script**
3. Save as: `scenes/tests/DialogueTest.gd`
4. Replace the code with:

```gdscript
extends Node2D

@onready var dialogue_box = $DialogueBox

func _ready():
    # Load the test dialogue
    var test_dialogue = load("res://resources/dialogue/test_dialogue.tres")
    
    # Show it after a short delay (so scene can load)
    await get_tree().create_timer(0.5).timeout
    dialogue_box.show_dialogue(test_dialogue)
```

## Step 5: Run the Test

1. Set this scene as Main Scene: **Project → Project Settings → Application → Run → Main Scene** → Select `DialogueTest.tscn`
2. Press **F5** to run
3. You should see the dialogue box appear at the bottom with:
   - "Adam" as the speaker name
   - "Hello! This is a test dialogue." as the first line
   - A "Continue" button

4. Click "Continue" to see the second line
5. Click "Continue" again to close the dialogue box

---

If you see the dialogue box and it works, the DialogueBox UI is working correctly! ✅

