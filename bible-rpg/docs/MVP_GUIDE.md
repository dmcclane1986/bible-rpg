# Bible RPG - MVP & Risk Mitigation Guide

**Purpose**: Define the absolute minimum viable product to ensure Version 1 finishes. Focus on **risk reduction, not feature addition**.

---

## 1️⃣ Minimum Playable Vertical Slice (MVP)

### Definition
The smallest playable version that proves the core loop works, from game launch to a clear stopping point.

### MVP Scope

**Start**: Player spawns in Garden of Eden  
**End**: Player witnesses The Fall, world changes visually, game shows "End of Chapter 1" message

### Exact Requirements

#### Scenes Required (3 total)
1. **`MainMenu.tscn`** - Start button only (can skip directly to game if needed)
2. **`GardenOfEden.tscn`** - The single playable map
3. **`DialogueBox.tscn`** - UI overlay for dialogue (no separate pause menu needed)

#### Systems Required (4 total)
1. **StoryFlags.gd** (Autoload) - Flag storage and get/set functions only
2. **DialogueBox.gd** - Display text, handle choices, set flags
3. **Player.gd** - Movement and interaction trigger
4. **NPCBase.gd** - Trigger dialogue when interacted

**Systems NOT Required for MVP**:
- QuestManager (can use flags directly)
- SaveSystem (cut if behind schedule)
- QuestLog UI
- Pause menu
- WorldStateManager (can be inline script in Garden scene)

#### Quests Required (1 total)
1. **"Name the Animals"** - Interact with 2 animals minimum (not 4)
   - Talk to Adam → get quest
   - Interact with Lion → sets flag
   - Interact with Eagle → sets flag
   - Quest completes automatically when both flags set
   - Talk to Adam again → triggers Fall event

**Quests NOT Required**:
- Gather Fruit (optional quest - cut it)
- Deliver Warning (can be simple dialogue choice, not a quest)

#### NPCs Required (4 total)
1. **Player** - Controllable character
2. **Adam** - Gives quest, talks after completion
3. **Lion** - Interactable animal
4. **Eagle** - Interactable animal

**NPCs NOT Required**:
- Eve (can be mentioned in dialogue, not needed as NPC)
- Additional animals (only 2 needed to prove the system)
- Serpent (can be environmental element, not NPC)

#### Story Flags Required (8 maximum)
```
MET_ADAM
NAMED_LION
NAMED_EAGLE
ANIMAL_NAMING_COMPLETE
WARNING_CHOICE_MADE (true = warned, false = didn't warn - use single flag)
FALL_OCCURRED
```

**Flags NOT Required**:
- Individual creation day flags (skip creation sequence)
- All animal flags (only 2 needed)
- Warning_GIVEN vs WARNING_IGNORED (use single WARNING_CHOICE_MADE)

#### Dialogue Required (4 sets)
1. **Adam Intro** - "Help me name the animals" (sets MET_ADAM flag)
2. **Adam Post-Naming** - "Thank you! Now about that tree..." (requires ANIMAL_NAMING_COMPLETE flag)
3. **Animal Interaction** - "You named the [animal]" (sets NAMED_[ANIMAL] flag)
4. **Warning Choice** - Simple yes/no: "Warn them?" (sets WARNING_CHOICE_MADE)

**Dialogue NOT Required**:
- Eve's dialogue (cut if behind)
- Post-fall dialogue (can end immediately after visual change)
- Multiple conversation branches
- Character-specific greetings

#### Map Requirements
- **Size**: 20x15 tiles maximum (320x480 pixels at 32x32 tiles)
- **Areas**: 
  - Spawn area
  - Adam's location
  - 2 animal locations
  - Tree area (visual only, can't interact)

**Map NOT Required**:
- Multiple zones
- Complex layouts
- Hidden areas
- Collectibles scattered around

### MVP Play Flow

```
1. Game starts → Player spawns in Garden
2. Player walks to Adam → Press E → See Adam intro dialogue
3. Adam offers to name animals → Player walks to Lion → Press E → Lion named
4. Player walks to Eagle → Press E → Eagle named
5. Player walks back to Adam → Press E → See post-naming dialogue
6. Choice appears: "Warn them about the tree?" → Player chooses
7. Screen fades or shows text: "The Fall occurred..."
8. Map changes color (simple modulate) OR shows "Aftermath" text overlay
9. Message appears: "End of Chapter 1" → Player can close game
```

**Total Play Time**: 5-10 minutes maximum

### What Proves Core Loop Works
- ✅ Player can move and interact
- ✅ Dialogue system works (text displays, choices work)
- ✅ Flags gate content (post-naming dialogue only shows after quest)
- ✅ Flags trigger world changes (fall flag changes visuals)
- ✅ Quest-like flow works (talk → interact → complete → new dialogue)

---

## 2️⃣ MVP Cut Line (If Behind Schedule)

**Priority Order**: Cut from bottom of list first.

### Cut Tier 5: Safe to Cut Immediately
1. **Save/Load System**
   - **Why Safe**: Game is 10 minutes long. Players can complete in one session.
   - **Impact**: None for MVP. Add post-MVP if time allows.
   - **Cut Method**: Remove SaveSystem.gd, remove save menu, remove save/load code.

2. **Quest Log UI**
   - **Why Safe**: Only 1 quest. Player remembers it. Can track in dialogue.
   - **Impact**: Minimal. Quest completion shown via dialogue.
   - **Cut Method**: Remove QuestLog.tscn, remove quest display code.

3. **Pause Menu**
   - **Why Safe**: ESC key can quit to desktop. Game is short.
   - **Impact**: Slight inconvenience only.
   - **Cut Method**: Remove PauseMenu.tscn, remove pause handling.

### Cut Tier 4: Cut if 2+ Days Behind
4. **Eve NPC**
   - **Why Safe**: Can mention Eve in Adam's dialogue. Story still works.
   - **Impact**: Slight narrative loss, but core story intact.
   - **Cut Method**: Remove Eve.tscn, remove Eve dialogue, update Adam dialogue to mention her.

5. **Third and Fourth Animals**
   - **Why Safe**: MVP only needs 2 animals to prove the system works.
   - **Impact**: Quest feels shorter, but proves quest system works.
   - **Cut Method**: Remove Deer.tscn and Fish.tscn, update quest to require only 2 animals.

6. **Gather Fruit Quest**
   - **Why Safe**: It's optional. Core story doesn't need it.
   - **Impact**: Less content, but main story flow unchanged.
   - **Cut Method**: Remove quest resource, remove fruit items, remove quest offering dialogue.

### Cut Tier 3: Cut if 4+ Days Behind
7. **Creation Sequence**
   - **Why Safe**: Can start directly in Garden. Creation can be mentioned in dialogue.
   - **Impact**: Loses opening, but gameplay starts faster.
   - **Cut Method**: Remove creation flags, remove creation dialogue/scenes, start in Garden.

8. **Warning Delivery Quest**
   - **Why Safe**: Warning choice can be dialogue-only, not a quest.
   - **Impact**: Less structured, but choice still works.
   - **Cut Method**: Make warning a simple dialogue choice, remove quest structure.

9. **Post-Fall Dialogue**
   - **Why Safe**: Can end immediately after visual change.
   - **Impact**: Less closure, but story complete.
   - **Cut Method**: End game right after FALL_OCCURRED flag sets and visuals change.

### Cut Tier 2: Cut if 6+ Days Behind
10. **Complex World Visual Changes**
    - **Why Safe**: Can use simple color modulation instead of tile layer swapping.
    - **Impact**: Less impressive, but proves world change system works.
    - **Cut Method**: Replace tile layer system with simple Color.modulate on map.

11. **Animal-Specific Dialogue**
    - **Why Safe**: Can use generic "You named an animal" message.
    - **Impact**: Less flavor, but functionality intact.
    - **Cut Method**: Use single dialogue for all animals.

### Cut Tier 1: Last Resort (Cut if 8+ Days Behind)
12. **Dialogue Choices**
    - **Why Safe**: Can make linear story. Choice adds replayability, not core loop.
    - **Impact**: Loses player agency, but core loop (talk → interact → complete) still works.
    - **Cut Method**: Remove choice handling, make all dialogue linear.

13. **World Visual Changes**
    - **Why Safe**: Core loop proven without visual changes. Flags still work.
    - **Impact**: Less satisfying ending, but all systems proven functional.
    - **Cut Method**: Remove world state changes, end game with text message only.

---

## 3️⃣ Hard Limits (Non-Negotiable Caps)

### Content Limits

**Maximum Quests**: **1 quest** (Name the Animals)
- If you finish early and want to add a second quest, resist. Polish the one quest instead.

**Maximum NPCs**: **4 NPCs** (Player, Adam, Lion, Eagle)
- This is the MVP requirement. Do not add more until MVP is complete and tested.

**Maximum Dialogue Lines per NPC**:
- **Adam**: 6 lines total (2 intro lines, 2 post-quest lines, 2 choice lines)
- **Animals**: 1 line each ("You named the [animal]")
- **Total Dialogue**: 10 lines maximum

**Maximum Story Flags**: **8 flags**
```
MET_ADAM
NAMED_LION
NAMED_EAGLE
ANIMAL_NAMING_COMPLETE
WARNING_CHOICE_MADE
FALL_OCCURRED
```
(Actually only 6 needed - the 8 is a buffer)

**Maximum Map Size**: **20x15 tiles** (640x480 pixels at 32x32)
- Do not make the map bigger. Small is better for MVP.

**Maximum Play Time**: **10 minutes**
- If playthrough takes longer, you have too much content. Cut something.

### Code Limits

**Maximum Script Files**: **8 scripts**
1. StoryFlags.gd
2. DialogueBox.gd
3. Player.gd
4. NPCBase.gd
5. Adam.gd (inherits NPCBase)
6. Animal.gd (inherits NPCBase)
7. GardenOfEden.gd (scene script)
8. Dialogue.gd (resource class)

**Maximum Scene Files**: **5 scenes**
1. MainMenu.tscn (or skip, go straight to game)
2. GardenOfEden.tscn
3. Player.tscn
4. DialogueBox.tscn
5. Adam.tscn (can reuse for animals with different sprites)

**Maximum Resource Files**: **6 resources**
1. Dialogue: adam_intro.tres
2. Dialogue: adam_post_naming.tres
3. Dialogue: animal_interaction.tres
4. Dialogue: warning_choice.tres
5. (Optional) Quest: name_animals.tres (or hardcode in script)

### Time Limits

**Maximum Development Time**: **15 days** (part-time)
- If you hit 15 days and MVP isn't done, cut features from Cut Line above.
- Do not extend timeline. Cut scope instead.

**Maximum Time per Feature**:
- Any single feature taking more than 1 day = too complex, simplify it.
- If stuck on something for 4+ hours, move on and use a simpler approach.

---

## 4️⃣ Explicit Non-Goals (Version 1 Does NOT)

### Replayability
- Version 1 does NOT need multiple playthroughs to be fun.
- One linear path is acceptable (choice can be cut if needed).
- No need for "what if" scenarios or branching narratives.

### Difficulty
- Version 1 does NOT need challenge or difficulty.
- No puzzles, no timing challenges, no resource management.
- Simple "walk and talk" is enough.

### Educational Completeness
- Version 1 does NOT need to teach Biblical history comprehensively.
- One story (Creation → Fall) is enough.
- No need for context, background, or theological explanations.

### Theological Depth
- Version 1 does NOT need deep theological exploration.
- Respectful narrative accuracy is enough.
- No need for commentary, interpretation, or multiple perspectives.

### Production Polish
- Version 1 does NOT need:
  - Polished animations (simple frame swaps are fine)
  - Background music (silence is acceptable)
  - Sound effects (can be silent)
  - Particle effects
  - Smooth transitions (instant cuts are fine)
  - Professional UI art (functional is enough)

### Technical Excellence
- Version 1 does NOT need:
  - Optimized code (functional is enough)
  - Error handling beyond basics
  - Input remapping
  - Graphics options
  - Fullscreen toggle
  - Multiple resolutions

### Content Completeness
- Version 1 does NOT need:
  - All animals named (2 is enough)
  - All creation days shown (can skip)
  - Multiple endings (one ending is fine)
  - Post-game content
  - Credits sequence

---

## 5️⃣ "Day Zero" Build Checklist

**Definition**: What must exist before considering the project "started" (ready for Phase 1).

### Project Structure
- [ ] Godot 4.x project created
- [ ] Folder structure exists:
  - [ ] `scenes/` folder
  - [ ] `scripts/` folder
  - [ ] `assets/` folder (can be empty)
  - [ ] `resources/` folder (can be empty)
- [ ] Project settings configured:
  - [ ] Window size set (1280x720)
  - [ ] Input map has: `move_up`, `move_down`, `move_left`, `move_right`, `interact`
  - [ ] Autoload configured (empty for now)

### Core Files Must Exist
- [ ] `scripts/singletons/StoryFlags.gd` exists (can have empty flags dict)
- [ ] `scripts/player/Player.gd` exists (can be empty script)
- [ ] `scripts/npcs/NPCBase.gd` exists (can be empty script)
- [ ] `scripts/dialogue/Dialogue.gd` exists (Resource class, can be minimal)

### Scenes Must Exist
- [ ] `scenes/world/GardenOfEden.tscn` exists (empty scene, just a Node2D root)
- [ ] `scenes/core/Player.tscn` exists (CharacterBody2D with Player.gd script attached)
- [ ] `scenes/core/UI/DialogueBox.tscn` exists (Control node, can be empty)

### Systems Must Compile
- [ ] All `.gd` files compile without errors (run "Check for Errors" in Godot)
- [ ] All scenes can be opened without errors
- [ ] Project can run (even if it's just an empty scene)

### "Hello World" Test
- [ ] Can run the project
- [ ] GardenOfEden scene can be set as main scene
- [ ] Scene runs without crashing (even if nothing visible)

### What is NOT Required for Day Zero
- ❌ Actual game content (flags, dialogue, quests)
- ❌ Art assets (placeholder squares are fine)
- ❌ Working systems (just file structure)
- ❌ Playable gameplay
- ❌ NPCs or interactions

**Day Zero Success Criteria**: Project opens, files exist in right places, no compilation errors, empty scene can run.

---

## 🛑 Final Reminders

### If You're Behind Schedule
1. Check Cut Line list → Cut from bottom tier first
2. Check Hard Limits → Are you exceeding caps? Cut back.
3. Check Non-Goals → Are you building something not required? Stop.

### If You Want to Add Something
1. Is it in the MVP requirements? If no → Don't add it.
2. Does it prove the core loop? If no → Don't add it.
3. Will it take more than 1 day? If yes → Simplify or cut it.

### If You're Stuck
1. Use the simplest solution that works (even if it's "bad code").
2. Move on if stuck > 4 hours. Come back later or cut the feature.
3. Functional > Perfect. Finish > Polish.

### Success Definition
**MVP is successful if**:
- Player can move
- Player can interact with NPCs
- Dialogue displays
- Flags gate content
- One quest completes
- World changes after story event
- Game has a clear ending

**MVP does NOT need**:
- To be fun (that's a bonus)
- To be polished (functional is enough)
- To be impressive (complete is enough)
- To be expandable (finishing is the goal)

---

**Remember**: The goal is to **finish Version 1**, not to make it perfect. Cut early, cut often, finish the game.

