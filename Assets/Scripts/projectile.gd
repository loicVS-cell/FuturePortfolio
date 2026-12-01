extends Area2D

@export var speed: float = 500.0
@export var direction: Vector2 = Vector2.RIGHT


func _ready():
	body_entered.connect(_on_body_entered)


func _physics_process(delta):
	if direction == Vector2.ZERO:
		return

	global_position += direction * speed * delta


func _on_body_entered(body):
	if body.is_in_group($"../Mob"):
		queue_free()
