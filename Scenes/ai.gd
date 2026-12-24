extends "res://Scenes/rocket.gd"

var aiSpeed = 62.5
func _physics_process(delta: float) -> void:
	var vel = Globals.ballPos - position
	var nerfSpeed =aiSpeed- aiSpeed*randf_range(0.7,1.2);
	vel.x=0
	velocity = vel *nerfSpeed
	move_and_slide()
