extends Node2D

@export var mob_scene : PackedScene

@export var min_spawn_distance: float = 900.0
@export var max_spawn_distance: float = 1200.0

func _on_timer_timeout() -> void:
	var mob = mob_scene.instantiate()

	# Random direction (full circle)
	var angle := randf() * TAU
	# Random distance between min and max
	var distance := randf_range(min_spawn_distance, max_spawn_distance)
	# Turn angle + distance into an offset
	var offset := Vector2.RIGHT.rotated(angle) * distance

	# Add to the main scene, NOT the player
	get_tree().current_scene.add_child(mob)
	mob.global_position = global_position + offset
