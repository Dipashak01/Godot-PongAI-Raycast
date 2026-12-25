extends CharacterBody2D
const SPEED := 200.0
func getYDir() -> float:
	return Input.get_action_strength("down") - Input.get_action_strength("up")
# Called when the node enters the scene tree for the first time.
func _physics_process(delta: float) -> void:
	var dir :Vector2=Vector2(0,getYDir())
	velocity = dir * SPEED
	move_and_slide()
