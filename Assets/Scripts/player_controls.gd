extends CharacterBody2D

@export var movement_speed : float = 500
var character_direction : Vector2

func _ready() -> void:
	add_to_group("player")

func _physics_process(_delta):
	character_direction.x = Input.get_axis("ui_left", "ui_right")
	character_direction.y = Input.get_axis("ui_up", "ui_down")
	
	if character_direction:
		velocity = character_direction.normalized() * movement_speed
	else:
		velocity = velocity.move_toward(Vector2.ZERO, movement_speed)
		
	move_and_slide()
