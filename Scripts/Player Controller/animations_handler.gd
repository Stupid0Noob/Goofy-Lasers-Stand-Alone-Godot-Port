extends AnimationTree

@onready var Animator: AnimationTree = $"."
var animation: String

@rpc("call_local")
func play(name: String):
	animation = name

func _process(delta: float) -> void:
	if animation == "idle":
		Animator.set("parameters/running/blend_amount", lerpf(Animator["parameters/running/blend_amount"], 0.0, 10 * delta))
		Animator.set("parameters/falling/blend_amount", lerpf(Animator["parameters/falling/blend_amount"], 0.0, 10 * delta))
	elif animation == "running":
		Animator.set("parameters/running/blend_amount", lerpf(Animator["parameters/running/blend_amount"], 1.0, 10 * delta))
		Animator.set("parameters/falling/blend_amount", lerpf(Animator["parameters/falling/blend_amount"], 0.0, 10 * delta))
	elif animation == "falling":
		Animator.set("parameters/running/blend_amount", lerpf(Animator["parameters/running/blend_amount"], 0.0, 10 * delta))
		Animator.set("parameters/falling/blend_amount", lerpf(Animator["parameters/falling/blend_amount"], 1.0, 10 * delta))
