# Phase 0 Setup Guide

This guide will help you complete Phase 0 setup in Godot.

## ✅ Step 1: Folder Structure (DONE)
The folder structure has been created in your project directory.

## 📝 Step 2: Configure Project Settings

### A. Window Settings
1. Open **Project → Project Settings**
2. Go to **Display → Window**
3. Set **Width**: `1280`
4. Set **Height**: `720`
5. (Optional) Set **Title**: `Bible RPG`

### B. Rendering Settings (For Pixel Art)
1. Still in **Project Settings**
2. Go to **Rendering → 2D**
3. Enable **Pixel Snap** (this helps pixel art look crisp)

### C. Input Map Configuration
1. In **Project Settings**, go to **Input Map**
2. Add the following input actions:

**move_up**
- Add event → Key → Arrow Up
- Add event → Key → W

**move_down**
- Add event → Key → Arrow Down
- Add event → Key → S

**move_left**
- Add event → Key → Arrow Left
- Add event → Key → A

**move_right**
- Add event → Key → Arrow Right
- Add event → Key → D

**interact**
- Add event → Key → E

**pause** (optional for now)
- Add event → Key → Escape

## 🔧 Step 3: Configure Autoload Singletons

1. In **Project Settings**, go to **Autoload**
2. Add the following singletons:

**StoryFlags**
- Path: `res://scripts/singletons/StoryFlags.gd`
- Node Name: `StoryFlags`
- ✅ Enable "Singleton" checkbox

**QuestManager**
- Path: `res://scripts/singletons/QuestManager.gd`
- Node Name: `QuestManager`
- ✅ Enable "Singleton" checkbox

3. Click **Close**

**Note**: Make sure the script files exist in `scripts/singletons/` folder (they should have been created automatically).

## 🎮 Step 4: Create a Test Scene

1. **File → New Scene**
2. Add a **Node2D** as root (rename to `TestScene`)
3. **Save Scene As** → `scenes/world/TestScene.tscn`
4. Add a **Label** node as child
5. Set Label text to: `"Phase 0 Setup Complete! StoryFlags and QuestManager should be loaded."`
6. In the scene script or a script attached to the root, add:

```gdscript
extends Node2D

func _ready():
    if StoryFlags:
        print("✅ StoryFlags loaded successfully")
        StoryFlags.set_flag("MET_ADAM")  # Test setting a flag
        print("Test flag value: ", StoryFlags.get_flag("MET_ADAM"))
    else:
        print("❌ StoryFlags not loaded")
    
    if QuestManager:
        print("✅ QuestManager loaded successfully")
    else:
        print("❌ QuestManager not loaded")
```

7. **Set this scene as Main Scene**: Project → Project Settings → Application → Run → Main Scene → Select `TestScene.tscn`
8. **Run the project** (F5) - You should see the label and print statements in the Output panel

## ✅ Step 5: Verify Setup

Check the following:

- [ ] Project runs without errors
- [ ] StoryFlags singleton loads (check Output panel)
- [ ] QuestManager singleton loads (check Output panel)
- [ ] Input map has all required actions
- [ ] Window size is 1280x720
- [ ] Pixel snap is enabled

## 📁 Step 6: Create Placeholder Sprites (Optional)

For Phase 0, you can skip this or create simple colored rectangles:

1. Create a simple 32x32 colored square sprite for testing
2. Save as `assets/sprites/player/placeholder.png`
3. You'll replace these in later phases

## 🎯 Phase 0 Complete!

Once the test scene runs successfully and both singletons load, Phase 0 is complete!

**Next Steps**: Move to Phase 1 - Core Systems Foundation, where you'll implement the full flag system, quest system, and dialogue system.

---

## Troubleshooting

### Singletons not loading?
- Check file paths are correct in Autoload settings
- Make sure scripts compile (no syntax errors)
- Check Output panel for error messages

### Input not working?
- Make sure Input Map actions are spelled exactly: `move_up`, `move_down`, `move_left`, `move_right`, `interact`
- Restart Godot if changes don't take effect

### Project won't run?
- Check for syntax errors in scripts (red X icons in FileSystem)
- Make sure Main Scene is set
- Check Output panel for specific errors

