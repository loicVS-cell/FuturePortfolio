class_name Skill
extends Node2D

@export var data: SkillData
#@onready var skill= Skill.new()


var timer: Timer

func _ready() -> void:
	timer = Timer.new()
	timer.wait_time = data.cooldown
	timer.timeout.connect(activate)
	add_child(timer)
	timer.start()

#func _ready()-> void:
#	ass_child(skill)

## Every skill type will replace this with its own behavior
func activate() -> void:
	print(data.skill_name, " activated! Damage: ", data.damage)
