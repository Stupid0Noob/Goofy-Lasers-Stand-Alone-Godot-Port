extends AnimationTree

@onready var Animator: AnimationTree = $"."

var animation: String

func play(name: String):
	animation = name

func _process(delta: float) -> void:
	if animation == "idle":
		Animator["parameters/walking/blend_amount"] = lerpf(Animator["parameters/walking/blend_amount"], 0.0, 10 * delta)
		Animator["parameters/jump/blend_amount"] = lerpf(Animator["parameters/jump/blend_amount"], 0.0, 10 * delta)
		Animator["parameters/falling/blend_amount"] = lerpf(Animator["parameters/falling/blend_amount"], 0.0, 10 * delta)
	elif animation == "walking":
		Animator["parameters/walking/blend_amount"] = lerpf(Animator["parameters/walking/blend_amount"], 1.0, 10 * delta)
		Animator["parameters/jump/blend_amount"] = lerpf(Animator["parameters/jump/blend_amount"], 0.0, 10 * delta)
		Animator["parameters/falling/blend_amount"] = lerpf(Animator["parameters/falling/blend_amount"], 0.0, 10 * delta)
	elif animation == "jump":
		Animator["parameters/walking/blend_amount"] = lerpf(Animator["parameters/walking/blend_amount"], 0.0, 10 * delta)
		Animator["parameters/jump/blend_amount"] = lerpf(Animator["parameters/jump/blend_amount"], 1.0, 10 * delta)
		Animator["parameters/falling/blend_amount"] = lerpf(Animator["parameters/falling/blend_amount"], 0.0, 10 * delta)
	elif animation == "falling":
		Animator["parameters/walking/blend_amount"] = lerpf(Animator["parameters/walking/blend_amount"], 0.0, 10 * delta)
		Animator["parameters/jump/blend_amount"] = lerpf(Animator["parameters/jump/blend_amount"], 0.0, 10 * delta)
		Animator["parameters/falling/blend_amount"] = lerpf(Animator["parameters/falling/blend_amount"], 1.0, 10 * delta)
