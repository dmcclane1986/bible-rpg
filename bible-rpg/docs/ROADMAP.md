# Bible RPG - Development Roadmap

## 🎯 Version 1 Goal
Complete, playable Creation → Fall narrative with core systems in place.

---

## 📅 Development Phases

### Phase 0: Project Setup (Day 1)
**Goal**: Get Godot project configured and basic structure in place.

#### Tasks
- [x] Create new Godot 4.x project
- [x] Set up folder structure (scenes/, scripts/, assets/, resources/)
- [x] Configure project settings:
  - [x] Window size (1280x720)
  - [x] Pixel snap enabled
  - [x] Input map configured (arrow keys/WASD, E for interact, ESC for pause)
- [x] Create autoload singletons:
  - [x] `StoryFlags.gd` (basic structure, empty flags dict)
  - [x] `QuestManager.gd` (skeleton)
- [x] Test scene created and verified
- [x] Set up git repository (optional but recommended)
- [x] Create placeholder sprites (colored squares) for testing

**Deliverable**: Project boots, basic structure exists, can run empty scene.

---

### Phase 1: Core Systems Foundation (Days 2-3)
**Goal**: Implement and test the foundational systems (flags, quests, dialogue).

#### Tasks

**Story Flags System**
- [x] Implement `StoryFlags.gd` with all Version 1 flags
- [x] Create flag set/get/check functions
- [x] Test flags in a simple test scene
- [x] Implement basic save/load for flags

**Quest System**
- [x] Create `Quest.gd` resource class
- [x] Implement `QuestManager.gd` with add/complete/check functions
- [x] Create 3 example quest resources (for testing)
- [x] Test quest flow in isolation

**Dialogue System**
- [x] Create `Dialogue.gd` resource class
- [x] Create `DialogueBox.tscn` UI scene
- [x] Implement `DialogueBox.gd` script (display text, handle choices)
- [x] Create 2-3 test dialogue resources
- [x] Test dialogue display and choice selection

**Integration Test**
- [x] Create simple test scene: NPC gives quest → player completes → dialogue updates
- [x] Verify flags update correctly
- [x] Verify quests start/complete properly

**Deliverable**: All core systems work independently and together. Test scene proves full flow.

---

### Phase 2: Player & Movement (Day 4)
**Goal**: Player character can move and interact with world.

#### Tasks
- [ ] Create `Player.tscn` scene:
  - [ ] Sprite node (placeholder or final art)
  - [ ] CharacterBody2D or RigidBody2D (CharacterBody2D recommended)
  - [ ] CollisionShape2D
  - [ ] InteractionArea (Area2D that detects nearby interactables)
- [x] Implement `Player.gd` script:
  - [x] Movement (arrow keys/WASD)
  - [ ] Animation (idle/walk - simple frame switching for now)
  - [x] Interaction detection (show prompt when near interactable)
  - [x] Interaction trigger (E key)
- [ ] Create simple test map (empty room with walls)
- [ ] Test player movement and collision
- [ ] Add simple interaction test (press E near object, prints message)

**Deliverable**: Player moves smoothly, can interact with objects, shows interaction prompts.

---

### Phase 3: World & NPCs (Days 5-7)
**Goal**: Create Garden of Eden map and NPCs.

#### Tasks

**Map Creation**
- [ ] Design Garden of Eden layout (sketch or plan)
- [ ] Create tileset (or use placeholder tiles)
- [ ] Create `GardenOfEden.tscn`:
  - [ ] TileMap with ground layer
  - [ ] Add collision layers (walls, trees, etc.)
  - [ ] Add background/midground layers
  - [ ] Position key areas (tree, animal areas, Adam/Eve locations)
- [ ] Add player to scene
- [ ] Add camera (follows player, constrained to map bounds)
- [ ] Test full map navigation

**NPCs**
- [x] Create `NPCBase.gd` script (base class with dialogue trigger)
- [ ] Create `Adam.tscn`:
  - [ ] Sprite
  - [ ] CollisionShape2D
  - [ ] InteractionArea
  - [ ] `Adam.gd` script (inherits from NPCBase)
- [ ] Create `Eve.tscn` (similar structure)
- [ ] Create `Animal.gd` base class
- [ ] Create animal scenes (Lion, Eagle, Deer, Fish)
- [ ] Place all NPCs on map
- [ ] Test interactions (talk to NPCs, see dialogue)

**World State System**
- [ ] Create `WorldStateManager.gd` script (attached to Garden scene)
- [ ] Implement function to check `FALL_OCCURRED` flag
- [ ] Add thorns layer to TileMap (hidden initially)
- [ ] Implement visual changes (color modulation, layer visibility)
- [ ] Test: Manually set `FALL_OCCURRED` flag, verify world changes

**Deliverable**: Full playable map with all NPCs, player can explore and talk to characters, world changes when flag is set.

---

### Phase 4: Content Implementation (Days 8-10)
**Goal**: Implement all Version 1 quests, dialogue, and story events.

#### Tasks

**Dialogue Content**
- [ ] Write all dialogue text
- [ ] Create dialogue resources for:
  - [ ] Adam intro
  - [ ] Adam post-naming
  - [ ] Eve intro
  - [ ] Eve post-fall
  - [ ] Animal interactions (4 animals)
  - [ ] Warning choice dialogue
  - [ ] Post-fall dialogues
- [ ] Link dialogues to NPCs (update NPC scripts to load correct dialogue)

**Quest Content**
- [ ] Create quest resources:
  - [ ] "Name the Animals" quest
  - [ ] "Gather Fruit" quest (optional)
  - [ ] "Deliver Warning" quest (conditional)
- [ ] Implement quest start conditions in NPC scripts
- [ ] Implement quest completion checks (animal interactions, item collection)
- [ ] Test full quest flow

**Story Events**
- [ ] Creation sequence (cutscene or dialogue sequence):
  - [ ] Day 1-7 brief narrative (can be simple text overlay)
  - [ ] Set creation flags appropriately
- [ ] Animal naming quest implementation:
  - [ ] Each animal sets individual flag when interacted
  - [ ] Check all flags to complete quest
  - [ ] Update dialogue after completion
- [ ] The Fall event:
  - [ ] Trigger when conditions met (choice-dependent)
  - [ ] Show event (cutscene or scripted sequence)
  - [ ] Set `FALL_OCCURRED` flag
  - [ ] Trigger world state change
  - [ ] Update all NPC dialogues

**Integration Testing**
- [ ] Play through full story:
  - [ ] Start → Meet Adam → Name animals → Meet Eve → Warning choice → Fall → World changes
- [ ] Test different choice paths
- [ ] Verify all flags set correctly
- [ ] Verify dialogues update based on flags
- [ ] Fix any bugs or missing connections

**Deliverable**: Complete playable story from start to finish. All quests work, all dialogues appear correctly, world changes trigger properly.

---

### Phase 5: Polish & Save System (Days 11-12)
**Goal**: Add save/load, polish UI, fix bugs.

#### Tasks

**Save/Load System**
- [ ] Create `SaveData.gd` resource class
- [ ] Implement save function (store flags, player position, quests)
- [ ] Implement load function (restore all state)
- [ ] Create `SaveLoadMenu.tscn` UI
- [ ] Implement save slot system (3 slots)
- [ ] Add save/load to pause menu
- [ ] Test: Save game, quit, load game, verify state restored

**UI Polish**
- [ ] Finalize dialogue box design (art, fonts)
- [ ] Add interaction prompt styling
- [ ] Create/import button sprites
- [ ] Add pause menu (with save/load options)
- [ ] Add main menu (if desired)
- [ ] Test all UI elements

**Bug Fixes & Polish**
- [ ] Playtest entire game
- [ ] Fix collision issues
- [ ] Fix dialogue timing/display issues
- [ ] Ensure all flags trigger correctly
- [ ] Polish animations (if time allows)
- [ ] Add sound effects (if time allows)
- [ ] Add background music (if time allows)

**Deliverable**: Polished, complete game with save/load functionality.

---

### Phase 6: Final Testing & Release Prep (Day 13)
**Goal**: Final testing, documentation, prepare for sharing.

#### Tasks
- [ ] Full playthrough testing (multiple paths)
- [ ] Test save/load edge cases
- [ ] Verify no crashes or game-breaking bugs
- [ ] Create simple README.md with:
  - [ ] Game description
  - [ ] Controls
  - [ ] How to play
- [ ] Export game build (Windows/Linux/Mac)
- [ ] Test exported build
- [ ] Celebrate! 🎉

**Deliverable**: Final, tested, exportable game ready to share.

---

## 📊 Time Estimates

| Phase | Estimated Days | Cumulative Days |
|-------|----------------|-----------------|
| Phase 0: Setup | 1 | 1 |
| Phase 1: Core Systems | 2 | 3 |
| Phase 2: Player | 1 | 4 |
| Phase 3: World & NPCs | 3 | 7 |
| Phase 4: Content | 3 | 10 |
| Phase 5: Polish | 2 | 12 |
| Phase 6: Testing | 1 | 13 |

**Total Estimated Time**: 10-15 days (assuming part-time development)

---

## 🎯 Milestones

### Milestone 1: Systems Complete
**After Phase 1**
- Flags, quests, and dialogue systems all work
- Can test complete flow in isolation

### Milestone 2: Playable Prototype
**After Phase 3**
- Player can move around map
- Can talk to NPCs
- World changes visually

### Milestone 3: Content Complete
**After Phase 4**
- Full story playable from start to finish
- All quests implemented
- All dialogues in place

### Milestone 4: Release Ready
**After Phase 6**
- Polished, tested, saveable game
- Ready to share or expand

---

## 🚦 Risk Mitigation

### Potential Issues

**Scope Creep**
- **Risk**: Adding features not in Version 1
- **Mitigation**: Refer back to DESIGN.md scope constraints
- **Rule**: If it's not in this roadmap, it's not in Version 1

**Complexity Creep**
- **Risk**: Making systems too complex
- **Mitigation**: Use simplest solution that works
- **Rule**: If a system takes more than 1 day to implement, simplify it

**Content Overload**
- **Risk**: Trying to add too much story content
- **Mitigation**: Focus on one complete chapter (Creation → Fall)
- **Rule**: If dialogue/quest adds more than 30 minutes, cut it

**Art Block**
- **Risk**: Spending too much time on art
- **Mitigation**: Use placeholders, finalize art in Phase 5
- **Rule**: Get gameplay working first, art comes later

---

## 🔄 Iteration Strategy

### Build → Test → Fix Cycle

After each phase:
1. **Build** the feature
2. **Test** it thoroughly
3. **Fix** any bugs
4. **Move on** to next phase (don't perfect, just make it work)

### Daily Goals

- Set one clear goal per day
- Complete that goal before moving on
- If stuck on something > 2 hours, simplify or ask for help

### Weekly Reviews

- End of each week: Play through what's been built
- Identify what's working well
- Identify what needs fixing
- Adjust roadmap if needed (but don't add scope)

---

## 📝 Development Notes

### Daily Log Template

```
Date: [Date]
Phase: [Phase Name]
Today's Goal: [Specific goal]

Completed:
- [Task 1]
- [Task 2]

Issues:
- [Problem encountered]

Next Steps:
- [What to do tomorrow]
```

### Version Control Strategy

- Commit after each completed task
- Use descriptive commit messages:
  - "Add StoryFlags singleton with basic functions"
  - "Implement animal naming quest completion"
- Tag milestones:
  - `git tag v0.1-milestone-1-systems-complete`
  - `git tag v0.2-milestone-2-playable-prototype`

---

## ✅ Definition of Done (Version 1)

The game is complete when:

- [x] Player can complete full Creation → Fall story
- [x] All quests are completable
- [x] All dialogues display correctly
- [x] World changes after The Fall
- [x] Save/load works
- [x] No game-breaking bugs
- [x] Game runs smoothly
- [x] Can be exported and run standalone

**When all checkboxes are ticked, Version 1 is DONE!** 🎉

---

## 🚀 Post-Version 1 (Future)

After Version 1 is complete and playable:

1. **Gather feedback** (from yourself or testers)
2. **Decide**: Expand or move to new project?
3. **If expanding**: Use same systems, add new content (new chapters)
4. **If moving on**: Take lessons learned to next project

Remember: **Finishing is more important than perfection.** Get Version 1 done, then decide what's next.

