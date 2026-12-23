extends Node2D

var ballScene:PackedScene = load("res://Scenes/ball.tscn")
var ball;
var size
var menu = load("res://Scenes/menu.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ball = ballScene.instantiate()
	add_child(ball);
	size = get_viewport().get_visible_rect().size

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("menu"):
		get_tree().change_scene_to_packed(menu)

func _physics_process(delta: float) -> void:
	if ball.position.x > size.x :
		Globals.score[0] += 1;
		Globals.ballDirection = Vector2(1,0.5).normalized()
		get_tree().reload_current_scene()
	elif ball.position.x < 0 :
		Globals.score[1] += 1;
		Globals.ballDirection = Vector2(-1,0.5).normalized()
		get_tree().reload_current_scene()
		
		
