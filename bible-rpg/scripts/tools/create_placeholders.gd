@tool
extends EditorScript

# Script to create placeholder sprites
# Run this script: File → Run Script (or Tools → Run Script)
# Select this file and click Run

func _run():
	print("Creating placeholder sprites...")
	
	# Create directories if they don't exist
	var dir = DirAccess.open("res://")
	
	if not dir.dir_exists("assets/sprites/player"):
		dir.make_dir_recursive("assets/sprites/player")
	if not dir.dir_exists("assets/sprites/npcs"):
		dir.make_dir_recursive("assets/sprites/npcs")
	
	# Create images (32x32 pixels)
	var size = Vector2i(32, 32)
	
	# Player - Blue
	var player_img = Image.create(size.x, size.y, false, Image.FORMAT_RGBA8)
	player_img.fill(Color.BLUE)
	player_img.save_png("res://assets/sprites/player/placeholder.png")
	print("✅ Created: assets/sprites/player/placeholder.png")
	
	# Adam - Green
	var adam_img = Image.create(size.x, size.y, false, Image.FORMAT_RGBA8)
	adam_img.fill(Color.GREEN)
	adam_img.save_png("res://assets/sprites/npcs/adam_placeholder.png")
	print("✅ Created: assets/sprites/npcs/adam_placeholder.png")
	
	# Eve - Magenta/Pink
	var eve_img = Image.create(size.x, size.y, false, Image.FORMAT_RGBA8)
	eve_img.fill(Color.MAGENTA)
	eve_img.save_png("res://assets/sprites/npcs/eve_placeholder.png")
	print("✅ Created: assets/sprites/npcs/eve_placeholder.png")
	
	# Lion - Orange
	var lion_img = Image.create(size.x, size.y, false, Image.FORMAT_RGBA8)
	lion_img.fill(Color(1.0, 0.53, 0.0))  # Orange color
	lion_img.save_png("res://assets/sprites/npcs/lion_placeholder.png")
	print("✅ Created: assets/sprites/npcs/lion_placeholder.png")
	
	# Eagle - Brown
	var eagle_img = Image.create(size.x, size.y, false, Image.FORMAT_RGBA8)
	eagle_img.fill(Color(0.55, 0.27, 0.075))  # Brown color
	eagle_img.save_png("res://assets/sprites/npcs/eagle_placeholder.png")
	print("✅ Created: assets/sprites/npcs/eagle_placeholder.png")
	
	print("\n🎉 All placeholder sprites created successfully!")
	print("Check the Output panel for confirmation.")
