class_name Projectile
extends Area2D

var direction: Vector2 = Vector2.RIGHT
var speed: float = 300.0
var damage: float = 1.0
var pierce: int = 1
var lifetime: float = 2.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	await get_tree().create_timer(lifetime).timeout
	queue_free()

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta

func _on_body_entered(body: Node) -> void:
	if not is_instance_valid(body):
		return

	if body.is_in_group("mob"):
		if body.has_method("take_damage"):
			body.take_damage(damage)

		pierce -= 1
		if pierce <= 0:
			queue_free()
