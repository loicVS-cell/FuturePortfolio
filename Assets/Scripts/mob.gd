extends CharacterBody2D

@export var speed: float = 100.0
@export var stop_distance: float = 10.0

@onready var player: Node2D = get_tree().get_first_node_in_group("player")

func _ready() -> void:
	if not player:
		push_error("Mob: no node in the 'player' group was found. Add the player to the 'player' group.")

func _physics_process(_delta: float) -> void:
	if not is_instance_valid(player):
		velocity = Vector2.ZERO
		return

	if global_position.distance_to(player.global_position) > stop_distance:
		velocity = global_position.direction_to(player.global_position) * speed
		look_at(player.global_position)
	else:
		velocity = Vector2.ZERO

	move_and_slide()
