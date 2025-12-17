#!/usr/bin/env python3
"""
Simple script to create 32x32 pixel placeholder sprites for testing.
Requires Pillow library: pip install Pillow
"""

from PIL import Image
import os

# Create directories if they don't exist
os.makedirs("assets/sprites/player", exist_ok=True)
os.makedirs("assets/sprites/npcs", exist_ok=True)

# Color definitions (RGB)
colors = {
    "player": (0, 0, 255),      # Blue
    "adam": (0, 255, 0),        # Green
    "eve": (255, 0, 255),       # Magenta/Pink
    "lion": (255, 136, 0),      # Orange
    "eagle": (139, 69, 19),     # Brown
}

# Create player placeholder
player_img = Image.new('RGB', (32, 32), colors["player"])
player_img.save("assets/sprites/player/placeholder.png")
print("✅ Created: assets/sprites/player/placeholder.png")

# Create NPC placeholders
npc_files = {
    "adam": "assets/sprites/npcs/adam_placeholder.png",
    "eve": "assets/sprites/npcs/eve_placeholder.png",
    "lion": "assets/sprites/npcs/lion_placeholder.png",
    "eagle": "assets/sprites/npcs/eagle_placeholder.png",
}

for npc_name, filepath in npc_files.items():
    img = Image.new('RGB', (32, 32), colors[npc_name])
    img.save(filepath)
    print(f"✅ Created: {filepath}")

print("\n🎉 All placeholder sprites created successfully!")
print("They are simple 32x32 colored squares ready for testing.")


