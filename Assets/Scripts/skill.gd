class_name Skill
extends Node2D

#@onready var skill= Skill.new()
@export var cooldown: float = 1.0

var timer: Timer

func _ready() -> void:
	timer = Timer.new()
	timer.wait_time = cooldown
	timer.timeout.connect(activate)
	add_child(timer)
	timer.start()

#func _ready()-> void:
#	ass_child(skill)

## Every skill type will replace this with its own behavior
func activate() -> void:
	print("Skill activated!")
