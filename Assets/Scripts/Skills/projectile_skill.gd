class_name ProjectileSkill
extends Skill

func activate() -> void:
	print("ProjectileSkill: activate() called")

	var p_data := data as ProjectileSkillData
	if p_data == null:
		print("ProjectileSkill: data is null")
		return
	if p_data.projectile_scene == null:
		print("ProjectileSkill: projectile_scene is null")
		return

	print("ProjectileSkill: spawning bullet at ", global_position)

	var projectile: Projectile = p_data.projectile_scene.instantiate()
	projectile.global_position = global_position
	projectile.direction = global_position.direction_to(get_global_mouse_position())
	projectile.speed = p_data.projectile_speed
	projectile.damage = p_data.damage
	projectile.pierce = p_data.pierce
	projectile.lifetime = p_data.lifetime

	get_tree().current_scene.add_child(projectile)
	print("ProjectileSkill: bullet added to scene")
