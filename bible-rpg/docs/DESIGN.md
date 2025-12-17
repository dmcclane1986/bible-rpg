# Bible RPG - Design Document

## 🎮 Project Overview

A small, story-driven 2D pixel-art RPG set in Biblical narratives, focused on being a **finishable first game**.

### Technical Stack
- **Engine**: Godot 4.x
- **Perspective**: Top-down 2D
- **Art Style**: 32×32 pixel tiles, 16-bit color palette, chibi-style characters
- **Target Platform**: Desktop (Windows/Mac/Linux)

### Design Philosophy
- **Story-first**: Narrative drives gameplay, not combat or stats
- **Simple systems**: Prefer straightforward, readable code over clever solutions
- **Finishable scope**: Every feature must serve Version 1's goal
- **Expandable foundation**: Structure allows growth, but doesn't require it

---

## 🎯 Core Gameplay Loop

```
[Explore] → [Talk to NPCs] → [Complete Simple Quest] → [Story Progresses] → [World Changes]
     ↑                                                                              ↓
     └──────────────────────────────────────────────────────────────────────────────┘
```

### Player Role
The player is a **witness/helper**, not a Biblical hero. They:
- Observe and participate in Biblical events
- Help Biblical characters with simple tasks
- Make choices that affect the story path
- Experience the narrative from a participant perspective

### Core Mechanics
1. **Movement**: Tile-based or free movement (Godot 4 physics)
2. **Interaction**: Talk to NPCs, examine objects
3. **Quest Completion**: Simple objectives (collect, deliver, speak)
4. **Story Progression**: Flags unlock new content
5. **World Changes**: Visual/narrative changes based on story state

---

## 📖 Version 1 Content: Creation to Fall

### Narrative Arc
1. **Creation Scene**: Player witnesses/helps with naming animals
2. **Garden of Eden**: Explore, interact with Adam & Eve
3. **The Warning**: Receive or ignore warning about the tree
4. **The Fall**: Witness the event (choice-dependent path)
5. **Aftermath**: World changes visually (thorns, darker palette, etc.)

### Playable Areas
- **One map**: Garden of Eden (small, focused area)
  - Central tree area
  - Animal gathering spots
  - Adam & Eve's location
  - Tree of Knowledge area (restricted initially)

### Characters
- **Player**: Customizable chibi character
- **Adam**: Main NPC, gives initial quests
- **Eve**: Main NPC, involved in key story moments
- **Animals**: 3-5 interactable creatures (naming quest)
- **Serpent**: Appears at key story moment (NPC or environmental)

### Quests (Example)
1. **Name the Animals**: Find and interact with animals to name them
2. **Gather Fruit**: Simple collection quest (optional)
3. **Deliver Message**: Optional warning delivery (choice-based)

### Story Events
- **Creation Day 1-6**: Brief narrative sequences (cutscenes or dialogue)
- **Animal Naming**: Interactive quest completion
- **The Warning**: Dialogue choice moment
- **The Fall**: Major story event (cutscene or scripted sequence)
- **World Transformation**: Visual change to map (thorns, color shift)

---

## 🚧 Scope Constraints (Version 1)

### ✅ INCLUDED
- Basic player movement (top-down)
- NPC dialogue system (flag-based branching)
- Simple quest system (objective tracking)
- Story flag system (global state management)
- One complete map (Garden of Eden)
- Visual world changes (palette swapping, tile changes)
- Save/load (story flags only)

### ❌ EXCLUDED (For Later Versions)
- Combat system
- Skill trees or character stats
- Inventory management (beyond quest items)
- Crafting or recipes
- Procedural generation
- Multiple maps/regions
- Character leveling or XP
- Complex item management
- Battle mechanics
- Status effects
- Equipment system

### 🎯 Success Criteria for Version 1
- Player can complete the full Creation → Fall narrative
- All quests are completable
- World visually changes after The Fall
- Story flags correctly gate content
- Experience feels complete (even if short)

---

## 🎨 Art & Presentation

### Visual Style
- **Tileset**: 32×32 pixels, 16-bit inspired palette
- **Characters**: Chibi-style, 32×32 or 48×48 sprites
- **UI**: Clean, pixel-art menus matching game style
- **Color Palette**: 
  - Pre-Fall: Bright greens, blues, warm earth tones
  - Post-Fall: Muted colors, browns, grays, thorns added

### Audio (Optional for V1)
- Background music: One track for Garden, one for post-Fall
- Sound effects: Footsteps, dialogue chimes, quest completion
- Voice acting: None (text-only dialogue)

---

## 🧭 Design Principles

### Simplicity First
- If there are two ways to do something, choose the simpler one
- Systems should be easy to understand when reading code
- Avoid premature optimization

### Story Flags as Foundation
- Everything gates behind story flags
- No exceptions, no edge cases
- Flags are the single source of truth for progression

### Finishability
- Every feature must serve Version 1
- "Nice to have" features are cut
- Focus on making one chapter feel complete

### Expandability Without Requirement
- Code structure allows adding maps later (but doesn't require it)
- Dialogue system can handle more branches (but doesn't need them)
- Flag system can scale (but V1 uses ~10-15 flags max)

---

## 📊 Player Experience Goals

### Emotional Beats
1. **Wonder**: Seeing the Garden for the first time
2. **Curiosity**: Exploring and talking to characters
3. **Agency**: Making choices that feel meaningful
4. **Impact**: Seeing the world change after The Fall
5. **Completion**: Feeling like you experienced a complete story

### Game Length
- **Target**: 15-30 minutes for first playthrough
- **Replayability**: Different choices lead to slightly different paths
- **Focus**: Quality over quantity

---

## 🔄 Future Expansion (Post-V1)

### Potential Next Chapters
- Cain and Abel
- Noah's Ark
- Tower of Babel
- (Each would use the same systems, just new content)

### Potential System Additions (If Needed)
- Multiple save slots
- Quest log UI
- Map markers
- Character portraits in dialogue
- More complex choice consequences

**Note**: These are NOT in Version 1 scope. Focus on finishing the Creation chapter first.

