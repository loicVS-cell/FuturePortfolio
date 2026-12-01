extends CharacterBody2D

@export var speed: float = 100.0
@onready var player_reference: CharacterBody2D
#@onready var player=$"../Player"

func _physics_process(_delta: float) -> void:
	if player_reference:
		#Calc direction to player
		var direction = global_position.direction_to(player_reference.global_position)
		
		#move towards the player
		velocity = direction * speed
		
		#move the mob
		move_and_slide()
