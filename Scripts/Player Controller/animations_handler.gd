extends AnimationTree

var weapon_animation_name: StringName = "None"

@rpc("call_local")
func play(animation_name: StringName):
	if animation_name == "Falling":
		set("parameters/Movements/conditions/Falling", true)
		set("parameters/Movements/conditions/Idle", false)
		set("parameters/Movements/conditions/Running", false)
		set("parameters/Movements/conditions/Jump", false)
	elif animation_name == "Idle":
		set("parameters/Movements/conditions/Falling", false)
		set("parameters/Movements/conditions/Idle", true)
		set("parameters/Movements/conditions/Running", false)
		set("parameters/Movements/conditions/Jump", false)
	elif animation_name == "Jump":
		set("parameters/Movements/conditions/Falling", false)
		set("parameters/Movements/conditions/Idle", false)
		set("parameters/Movements/conditions/Running", false)
		set("parameters/Movements/conditions/Jump", true)
	elif animation_name == "Running":
		set("parameters/Movements/conditions/Falling", false)
		set("parameters/Movements/conditions/Idle", false)
		set("parameters/Movements/conditions/Running", true)
		set("parameters/Movements/conditions/Jump", false)

@rpc("call_local")
func play_weapon(animation_name: StringName):
	weapon_animation_name = animation_name

@rpc("call_local")
func play_shoot():
	if weapon_animation_name == "Light":
		set("parameters/Weapons/LightVariant/conditions/Shoot", true)
		animation_finished.connect(end_shoot.rpc)
	elif weapon_animation_name == "Medium":
		set("parameters/Weapons/MediumVariant/conditions/Shoot", true)
		animation_finished.connect(end_shoot.rpc)
	elif weapon_animation_name == "Heavy":
		set("parameters/Weapons/HeavyVariant/conditions/Shoot", true)
		animation_finished.connect(end_shoot.rpc)

@rpc("call_local")
func end_shoot(animation_name: StringName):
	if animation_name.find("Shoot"):
		set("parameters/Weapons/" + weapon_animation_name + "Variant/conditions/Shoot", false)

func _process(delta: float) -> void:
	if weapon_animation_name == "Light":
		set("parameters/Weapons/conditions/Light", true)
		set("parameters/Weapons/conditions/Medium", false)
		set("parameters/Weapons/conditions/Heavy", false)
		set("parameters/Unholster/blend_amount", lerp(get("parameters/Unholster/blend_amount"), 1.0, 10.0 * delta))
	elif weapon_animation_name == "Medium":
		set("parameters/Weapons/conditions/Light", false)
		set("parameters/Weapons/conditions/Medium", true)
		set("parameters/Weapons/conditions/Heavy", false)
		set("parameters/Unholster/blend_amount", lerp(get("parameters/Unholster/blend_amount"), 1.0, 10.0 * delta))
	elif weapon_animation_name == "Heavy":
		set("parameters/Weapons/conditions/Light", false)
		set("parameters/Weapons/conditions/Medium", false)
		set("parameters/Weapons/conditions/Heavy", true)
		set("parameters/Unholster/blend_amount", lerp(get("parameters/Unholster/blend_amount"), 1.0, 10.0 * delta))
	elif weapon_animation_name == "None":
		set("parameters/Weapons/conditions/Light", false)
		set("parameters/Weapons/conditions/Medium", false)
		set("parameters/Weapons/conditions/Heavy", false)
		set("parameters/Unholster/blend_amount", lerp(get("parameters/Unholster/blend_amount"), 0.0, 10.0 * delta))
