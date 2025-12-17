# Bible RPG - Development Documentation

A small, story-driven 2D pixel-art RPG set in Biblical narratives, built with Godot 4.x. This is a **first game project** focused on being finishable and complete.

---

## 📚 Documentation Overview

This repository contains complete planning and design documentation for the Bible RPG project:

### Core Documents

1. **[DESIGN.md](DESIGN.md)** - High-level design document
   - Project overview and philosophy
   - Core gameplay loop
   - Version 1 content scope
   - Scope constraints (what's included/excluded)
   - Design principles

2. **[SYSTEMS.md](SYSTEMS.md)** - Technical system designs
   - Story Flag System (complete design)
   - Quest System (data structures and flow)
   - Dialogue System (branching logic)
   - Interaction System
   - World State System
   - Save/Load System

3. **[PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)** - Godot project organization
   - Recommended folder layout
   - Key scenes and their purposes
   - Autoload singletons configuration
   - Script architecture
   - Asset organization
   - Naming conventions

4. **[ROADMAP.md](ROADMAP.md)** - Development roadmap
   - Phased development plan (6 phases)
   - Day-by-day task breakdown
   - Milestones and deliverables
   - Risk mitigation strategies
   - Definition of done

5. **[EXAMPLES.md](EXAMPLES.md)** - Code examples
   - Complete GDScript implementations
   - Story Flags singleton code
   - Quest Manager implementation
   - Dialogue system code
   - NPC base class
   - Player controller
   - World state manager
   - Save/load functions

6. **[MVP_GUIDE.md](MVP_GUIDE.md)** - MVP & Risk Mitigation ⚠️ **READ THIS FIRST**
   - Minimum playable vertical slice definition
   - MVP cut line (what to cut if behind schedule)
   - Hard limits (non-negotiable caps)
   - Explicit non-goals
   - Day Zero build checklist
   - Risk reduction strategies

---

## 🎯 Project Scope (Version 1)

### What's Included
- Creation → Garden of Eden → Fall narrative
- Story flag-based progression (no XP, no stats)
- Simple quest system
- Flag-based dialogue branching
- One complete map (Garden of Eden)
- Visual world changes after story events
- Save/load functionality

### What's Excluded
- Combat system
- Skill trees or character stats
- Complex inventory management
- Multiple maps/regions
- Character leveling
- Procedural generation

**Goal**: One complete, playable chapter that feels finished, not a tech demo.

---

## 🚀 Quick Start Guide

### 1. Read the Documentation
**First**: Read **[MVP_GUIDE.md](MVP_GUIDE.md)** to understand the absolute minimum scope and risk mitigation strategies.

**Then**: Read **[DESIGN.md](DESIGN.md)** to understand the overall vision and scope.

### 2. Review the Systems
Read **[SYSTEMS.md](SYSTEMS.md)** to understand how the game systems work together.

### 3. Set Up Your Project
Follow **[PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)** to create the folder structure and set up the Godot project.

### 4. Follow the Roadmap
Use **[ROADMAP.md](ROADMAP.md)** as your development guide, phase by phase.

### 5. Reference Code Examples
Use **[EXAMPLES.md](EXAMPLES.md)** as reference when implementing the systems.

---

## 🎮 Core Gameplay Concept

The player is a **witness/helper** in Biblical stories, not the main hero. They:
- Explore the Garden of Eden
- Help Biblical characters (Adam, Eve) with simple tasks
- Make choices that affect the story
- Experience narrative progression through story flags

### Gameplay Loop
```
Explore → Talk to NPCs → Complete Simple Quest → Story Progresses → World Changes
```

---

## 🛠️ Technical Stack

- **Engine**: Godot 4.x (2D)
- **Language**: GDScript
- **Art Style**: 32×32 pixel tiles, 16-bit color palette, chibi characters
- **Platform**: Desktop (Windows/Mac/Linux)

---

## 📋 Development Philosophy

### Core Principles

1. **Simplicity First**: Choose the simplest solution that works
2. **Story Flags as Foundation**: Everything gates behind story flags
3. **Finishability**: Every feature must serve Version 1's goal
4. **Expandable Without Requirement**: Structure allows growth, but doesn't require it

### Rule of Thumb
If something seems "cool but complex," **cut it**.
If there are multiple options, choose the **simplest one**.

---

## 📊 Development Timeline

**Estimated Time**: 10-15 days (part-time development)

See **[ROADMAP.md](ROADMAP.md)** for detailed phase breakdown:
- Phase 0: Project Setup (1 day)
- Phase 1: Core Systems (2 days)
- Phase 2: Player & Movement (1 day)
- Phase 3: World & NPCs (3 days)
- Phase 4: Content Implementation (3 days)
- Phase 5: Polish & Save System (2 days)
- Phase 6: Final Testing (1 day)

---

## 🎯 Success Criteria

Version 1 is complete when:
- ✅ Player can complete full Creation → Fall story
- ✅ All quests are completable
- ✅ All dialogues display correctly
- ✅ World changes after The Fall
- ✅ Save/load works
- ✅ No game-breaking bugs
- ✅ Game runs smoothly
- ✅ Can be exported and run standalone

---

## 📖 How to Use This Documentation

### For Planning
1. **Start with MVP_GUIDE.md** - Understand the minimum scope and cut lines
2. Read DESIGN.md to understand the vision
3. Review SYSTEMS.md to understand technical approach
4. Use ROADMAP.md to plan your development schedule

### For Development
1. Set up project structure (PROJECT_STRUCTURE.md)
2. Implement systems using EXAMPLES.md as reference
3. Follow roadmap phases (ROADMAP.md)
4. Reference SYSTEMS.md for design details

### For Reference
- EXAMPLES.md - Copy-paste ready code
- SYSTEMS.md - System design details
- PROJECT_STRUCTURE.md - File organization

---

## 🚧 Important Notes

### Scope Management
This documentation intentionally keeps Version 1 small and finishable. Resist the urge to add features not in the scope. **Finish first, expand later**.

### Code Style
- Use clear, readable variable names
- Comment complex logic
- Follow Godot naming conventions (see PROJECT_STRUCTURE.md)

### Iteration
Build → Test → Fix → Move On. Don't perfect each feature before moving to the next phase.

---

## 🔄 Post-Version 1

After Version 1 is complete:
1. **Gather feedback** (from yourself or testers)
2. **Decide**: Expand or move to new project?
3. **If expanding**: Use same systems, add new content (new chapters)
4. **If moving on**: Take lessons learned to next project

Remember: **Finishing is more important than perfection.**

---

## 📝 License & Credits

This is a personal/first-game project. Use this documentation as you wish.

**Note**: This project uses Biblical narratives. Maintain respect for the source material.

---

## 🎉 Ready to Start?

1. **Read [MVP_GUIDE.md](MVP_GUIDE.md) first** - Understand minimum scope and risk mitigation
2. **Read [DESIGN.md](DESIGN.md)** - Understand the overall vision
3. **Set up your Godot project** following [PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)
4. **Follow [ROADMAP.md](ROADMAP.md)** phase by phase
5. **Reference [EXAMPLES.md](EXAMPLES.md)** when coding
6. **Keep [SYSTEMS.md](SYSTEMS.md)** handy for design questions
7. **Refer back to [MVP_GUIDE.md](MVP_GUIDE.md)** if you fall behind schedule

**Good luck, and happy game development!** 🎮

---

*Last Updated: Project initialization*
*Version: 1.0.0 (Design Phase)*

