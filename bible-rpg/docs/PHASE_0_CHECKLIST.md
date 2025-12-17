# Phase 0 Step-by-Step Checklist

Follow each step in order. Check off items as you complete them.

---

## ✅ Item 1: Configure Window Size

**Location**: Project → Project Settings → Display → Window

1. [ ] Open Project Settings (Ctrl+Alt+P or Project menu)
2. [ ] Navigate to **Display → Window** (left sidebar)
3. [ ] Set **Width** to `1280`
4. [ ] Set **Height** to `720`
5. [ ] (Optional) Set **Title** to `Bible RPG`
6. [ ] Click **Close** button

**Verify**: After closing, your project window settings are saved.

---

## ✅ Item 2: Enable Pixel Snap

**Location**: Project → Project Settings → Rendering → 2D

1. [ ] In Project Settings, navigate to **Rendering → 2D** (left sidebar)
2. [ ] Find **Use Pixel Snap** option
3. [ ] Check the box to enable it
4. [ ] Click **Close**

**Verify**: Pixel snap is now enabled for your 2D project.

---

## ✅ Item 3: Configure Input Map

**Location**: Project → Project Settings → Input Map

1. [ ] In Project Settings, navigate to **Input Map** (left sidebar)

### Add move_up action:
2. [ ] Click **Add New Action** button
3. [ ] Type `move_up` (no spaces, exactly as shown)
4. [ ] Click **OK**
5. [ ] Click the **+** button next to move_up
6. [ ] Select **Key** → Press **Arrow Up** key → Click **OK**
7. [ ] Click the **+** button again next to move_up
8. [ ] Select **Key** → Press **W** key → Click **OK**

### Add move_down action:
9. [ ] Click **Add New Action** button
10. [ ] Type `move_down`
11. [ ] Click **OK**
12. [ ] Click **+** → **Key** → **Arrow Down** → **OK**
13. [ ] Click **+** → **Key** → **S** → **OK**

### Add move_left action:
14. [ ] Click **Add New Action** button
15. [ ] Type `move_left`
16. [ ] Click **OK**
17. [ ] Click **+** → **Key** → **Arrow Left** → **OK**
18. [ ] Click **+** → **Key** → **A** → **OK**

### Add move_right action:
19. [ ] Click **Add New Action** button
20. [ ] Type `move_right`
21. [ ] Click **OK**
22. [ ] Click **+** → **Key** → **Arrow Right** → **OK**
23. [ ] Click **+** → **Key** → **D** → **OK**

### Add interact action:
24. [ ] Click **Add New Action** button
25. [ ] Type `interact`
26. [ ] Click **OK**
27. [ ] Click **+** → **Key** → **E** → **OK**

### Add pause action (optional):
28. [ ] Click **Add New Action** button
29. [ ] Type `pause`
30. [ ] Click **OK**
31. [ ] Click **+** → **Key** → **Escape** → **OK**

32. [ ] Click **Close**

**Verify**: You should see all 6 actions listed in Input Map (move_up, move_down, move_left, move_right, interact, pause).

---

## ✅ Item 4: Configure Autoload Singletons

**Location**: Project → Project Settings → Autoload

1. [ ] In Project Settings, navigate to **Autoload** (left sidebar)

### Add StoryFlags singleton:
2. [ ] In the **Path** field, click the folder icon (📁)
3. [ ] Navigate to `scripts/singletons/StoryFlags.gd`
4. [ ] Select `StoryFlags.gd` and click **Open**
5. [ ] In **Node Name** field, make sure it says `StoryFlags`
6. [ ] Check the **Singleton** checkbox (important!)
7. [ ] Click **Add** button

### Add QuestManager singleton:
8. [ ] In the **Path** field, click the folder icon (📁)
9. [ ] Navigate to `scripts/singletons/QuestManager.gd`
10. [ ] Select `QuestManager.gd` and click **Open**
11. [ ] In **Node Name** field, make sure it says `QuestManager`
12. [ ] Check the **Singleton** checkbox
13. [ ] Click **Add** button

14. [ ] Click **Close**

**Verify**: Both `StoryFlags` and `QuestManager` should appear in the Autoload list with checkmarks.

---

## ✅ Item 5: Create Test Scene

1. [ ] **File → New Scene** (or Ctrl+N)
2. [ ] In the "Create Root Node" dialog, select **Node2D**
3. [ ] Click **Create**
4. [ ] In the Scene panel (left), rename `Node2D` to `TestScene` (F2 or right-click → Rename)
5. [ ] **Save Scene As** (Ctrl+Shift+S)
6. [ ] Navigate to `scenes/world/` folder
7. [ ] Name it `TestScene.tscn`
8. [ ] Click **Save**

---

## ✅ Item 6: Add Label to Test Scene

1. [ ] In the Scene panel, select `TestScene` (the root node)
2. [ ] Click the **+** button (or right-click → Add Child Node)
3. [ ] Search for **Label** node
4. [ ] Select **Label** and click **Create**
5. [ ] In the Inspector panel (right), find the **Text** property
6. [ ] Set text to: `Phase 0 Setup Complete!`
7. [ ] (Optional) In the Inspector, expand **Theme Overrides → Fonts**
8. [ ] Set **Font Size** to `24` for better visibility

---

## ✅ Item 7: Add Test Script to Verify Singletons

1. [ ] Select `TestScene` (root node) in Scene panel
2. [ ] Click the **Attach Script** button (paper icon) or right-click → Attach Script
3. [ ] Click **Create** (path should be `scenes/world/TestScene.gd`)
4. [ ] Replace the default code with:

```gdscript
extends Node2D

func _ready():
    print("=" * 50)
    print("Phase 0 Test Scene Running")
    print("=" * 50)
    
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
    
    print("=" * 50)
```

5. [ ] Save the script (Ctrl+S)

---

## ✅ Item 8: Set Test Scene as Main Scene

1. [ ] **Project → Project Settings → Application → Run**
2. [ ] In **Main Scene** field, click the folder icon
3. [ ] Navigate to `scenes/world/TestScene.tscn`
4. [ ] Select it and click **Open**
5. [ ] Click **Close**

**Verify**: The Main Scene path should now show `res://scenes/world/TestScene.tscn`

---

## ✅ Item 9: Test Run the Project

1. [ ] Press **F5** (or click the Play button ▶️)
2. [ ] If prompted "Main scene has not been set", go back to Item 8
3. [ ] Check the **Output** panel at the bottom of Godot
4. [ ] You should see:
   - `==================================================`
   - `Phase 0 Test Scene Running`
   - `==================================================`
   - `✅ StoryFlags loaded successfully`
   - `Flag set: MET_ADAM = true`
   - `Test flag value: true`
   - `✅ QuestManager loaded successfully`
   - `==================================================`
5. [ ] A game window should open showing "Phase 0 Setup Complete!" text
6. [ ] Close the game window (or press F8 to stop)

**If you see errors**: Check the troubleshooting section below.

---

## ✅ Item 10: (Optional) Set Up Git Repository

1. [ ] Open terminal/command prompt in your project folder (`bible-rpg`)
2. [ ] Run: `git init`
3. [ ] Create `.gitignore` file with:
   ```
   # Godot-specific ignores
   *.import
   .import/
   export.cfg
   export_presets.cfg
   
   # Godot-specific ignores (4.x)
   .godot/
   
   # System-specific
   .DS_Store
   Thumbs.db
   ```
4. [ ] Run: `git add .`
5. [ ] Run: `git commit -m "Initial commit: Phase 0 setup complete"`

---

## ✅ Item 11: (Optional) Create Placeholder Sprites

You can skip this for now and add sprites in Phase 2, but if you want placeholders:

1. [ ] Create a 32x32 pixel colored square (in any image editor)
2. [ ] Save as `assets/sprites/player/placeholder.png`
3. [ ] Repeat for NPCs: `assets/sprites/npcs/placeholder.png`

---

## 🎉 Phase 0 Complete!

Once Items 1-9 are done and the test scene runs successfully, **Phase 0 is complete!**

**Next**: Move to Phase 1 - Core Systems Foundation

---

## 🛠️ Troubleshooting

### Singletons not loading?
- Check Project Settings → Autoload → Both should have checkmarks
- Verify file paths: `res://scripts/singletons/StoryFlags.gd` and `res://scripts/singletons/QuestManager.gd`
- Make sure scripts compile (check for red X icons in FileSystem panel)

### Test scene doesn't run?
- Make sure Main Scene is set (Item 8)
- Check for script errors (red X in FileSystem or errors in Output panel)
- Verify TestScene.tscn is saved in `scenes/world/`

### Input Map not working?
- Make sure action names are EXACT: `move_up`, `move_down`, etc. (no typos)
- Restart Godot if changes don't take effect
- Check Project Settings → Input Map shows all 6 actions

### Window size wrong?
- Verify Project Settings → Display → Window → Width: 1280, Height: 720
- Close and reopen Godot to see changes

---

**Status**: Check off items as you complete them, then move to Phase 1!

