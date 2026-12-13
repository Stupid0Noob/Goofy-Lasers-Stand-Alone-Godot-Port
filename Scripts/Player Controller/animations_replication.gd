extends AnimationTree

@export var state: StringName:
	set(value): if get("parameters/StateMachine/playback"): get("parameters/StateMachine/playback").travel(value, false)
	get(): return get("parameters/StateMachine/playback").get_current_node()
