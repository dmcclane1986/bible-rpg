extends CharacterBody2D

# Player Controller
# Handles player movement and interaction

const SPEED = 200.0
const INTERACTION_RANGE = 50.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var interaction_area: Area2D = $InteractionArea
@onready var interaction_prompt: Label = $InteractionPrompt

var interactable_npc = null

func _ready() -> void:
    add_to_group("player")
    
    # Set up interaction area (will be configured in scene)
    if interaction_area:
        interaction_area.body_entered.connect(_on_npc_entered)
        interaction_area.body_exited.connect(_on_npc_exited)
    
    if interaction_prompt:
        interaction_prompt.visible = false

func _physics_process(delta: float) -> void:
    # Get input direction
    var direction = Vector2.ZERO
    if Input.is_action_pressed("move_up"):
        direction.y -= 1
    if Input.is_action_pressed("move_down"):
        direction.y += 1
    if Input.is_action_pressed("move_left"):
        direction.x -= 1
    if Input.is_action_pressed("move_right"):
        direction.x += 1
    
    # Normalize diagonal movement
    direction = direction.normalized()
    
    # Apply movement
    velocity = direction * SPEED
    move_and_slide()
    
    # Handle interaction input
    if Input.is_action_just_pressed("interact"):
        _try_interact()
    
    # Update sprite direction
    if sprite and direction.x != 0:
        sprite.flip_h = direction.x < 0

func _on_npc_entered(body: Node2D) -> void:
    if body.has_method("interact"):
        interactable_npc = body
        if interaction_prompt:
            interaction_prompt.visible = true
            interaction_prompt.text = "Press E to interact"

func _on_npc_exited(body: Node2D) -> void:
    if body == interactable_npc:
        interactable_npc = null
        if interaction_prompt:
            interaction_prompt.visible = false

func _try_interact() -> void:
    if interactable_npc and interactable_npc.has_method("interact"):
        interactable_npc.interact()

