extends CharacterBody2D

@export var max_health: float = 2.0
@export var speed: float = 100.0
@export var stop_distance: float = 10.0

var current_health: float = 2.0

@onready var player: Node2D = get_tree().get_first_node_in_group("player")
@onready var health_bar: ProgressBar = $HealthBar

func _ready() -> void:
	add_to_group("mob")
	current_health = max_health
	health_bar.set("min", 0.0)
	health_bar.set("max", max_health)
	health_bar.set("value", current_health)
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

func take_damage(amount: float) -> void:
	current_health -= amount
	health_bar.set("value", current_health)
	print("Mob took ", amount, " damage. Health: ", current_health)
	
	if current_health <= 0:
		die()

func die() -> void:
	queue_free()
