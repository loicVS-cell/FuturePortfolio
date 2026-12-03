class_name Stats
extends Resource

signal health_depleted
signal health_changed(cur_health: float, max_health: float)

@export var base_max_health: float = 2.0
@export var base_damage_modifer: float = 1.0
@export var base_movement_speed: float = 1.0

var current_max_health: float = 2.0
var current_damage_modifer: int = 1.0
var current_movement_speed: float = 1.0

var health: int = 0.0: set = _on_health_set

func _init() -> void:
	setup_stats.call_deferred()

func setup_stats() -> void:
	health = current_max_health

func _on_health_set(new_value:float) -> void:
	health = clampf(new_value, 0.0,current_max_health)
	health_changed.emit(health, current_max_health)
	if health <= 0.0:
		health_depleted.emit() 
