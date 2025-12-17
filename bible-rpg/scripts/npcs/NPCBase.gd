extends CharacterBody2D
class_name NPCBase

# Base NPC Class
# All NPCs inherit from this

@export var npc_name: String = "NPC"
@export var dialogue_id: String = ""  # Default dialogue to show
@export var interaction_range: float = 50.0

@onready var interaction_area: Area2D = $InteractionArea
@onready var sprite: Sprite2D = $Sprite2D

var player_in_range: bool = false
var player_node: Node2D = null

signal dialogue_started

func _ready() -> void:
    # Set up interaction area
    if interaction_area:
        interaction_area.body_entered.connect(_on_player_entered)
        interaction_area.body_exited.connect(_on_player_exited)
        var shape = interaction_area.get_node_or_null("CollisionShape2D")
        if shape:
            var circle_shape = CircleShape2D.new()
            circle_shape.radius = interaction_range
            shape.shape = circle_shape

func _on_player_entered(body: Node2D) -> void:
    if body.is_in_group("player"):
        player_in_range = true
        player_node = body

func _on_player_exited(body: Node2D) -> void:
    if body.is_in_group("player"):
        player_in_range = false
        player_node = null

# Called when player interacts (E key pressed near NPC)
func interact() -> void:
    if not player_in_range:
        return
    
    var dialogue = _get_current_dialogue()
    if dialogue:
        # Dialogue will be handled by DialogueBox (Phase 1)
        dialogue_started.emit()
        print("NPC ", npc_name, " interacted")

# Override this in child classes to return appropriate dialogue
func _get_current_dialogue():
    # Will be implemented in Phase 1
    return null

