# Creating Placeholder Sprites

Quick guide to create simple 32x32 pixel placeholder sprites for testing.

## Method 1: Create in Godot (Easiest!)

Godot can create simple colored rectangles directly:

### Create Player Sprite:

1. **File → New Resource**
2. Select **ImageTexture**
3. Click **New ImageTexture**
4. In Inspector, click **New Image**
5. Set **Width**: `32`, **Height**: `32`
6. Click **Create**
7. Click **Fill** button (paint bucket icon) and choose a color (e.g., blue for player)
8. **Save As**: `assets/sprites/player/placeholder.png`

### Create NPC Sprites:

Repeat the above for each NPC:
- **Adam**: Green color → `assets/sprites/npcs/adam_placeholder.png`
- **Eve**: Pink/Purple color → `assets/sprites/npcs/eve_placeholder.png`
- **Lion**: Orange/Brown color → `assets/sprites/npcs/lion_placeholder.png`
- **Eagle**: Brown color → `assets/sprites/npcs/eagle_placeholder.png`

---

## Method 2: Use Any Image Editor (Paint, GIMP, Photoshop, etc.)

1. Create new image: **32x32 pixels**
2. Fill with solid color:
   - **Player**: Blue (#0000FF)
   - **Adam**: Green (#00FF00)
   - **Eve**: Pink/Purple (#FF00FF)
   - **Lion**: Orange (#FF8800)
   - **Eagle**: Brown (#8B4513)
3. Save as PNG files in the correct folders

---

## Method 3: Use Online Tool

1. Go to any online pixel art tool (like Piskel, Pixilart, etc.)
2. Set canvas to 32x32
3. Fill with solid color
4. Export as PNG
5. Save to appropriate folder

---

## File Structure After Creation:

```
assets/
└── sprites/
    ├── player/
    │   └── placeholder.png (32x32, blue)
    └── npcs/
        ├── adam_placeholder.png (32x32, green)
        ├── eve_placeholder.png (32x32, pink)
        ├── lion_placeholder.png (32x32, orange)
        └── eagle_placeholder.png (32x32, brown)
```

---

## Quick Color Reference:

- **Player**: `#0000FF` (Blue)
- **Adam**: `#00FF00` (Green)
- **Eve**: `#FF00FF` (Magenta/Pink)
- **Lion**: `#FF8800` (Orange)
- **Eagle**: `#8B4513` (Brown)

---

## Testing After Creation:

Once created, you can test them by:
1. Creating a simple test scene
2. Adding Sprite2D nodes
3. Assigning the placeholder textures
4. They should appear as colored squares in the game

---

**Note**: These are just placeholders! You'll replace them with actual pixel art sprites later.


