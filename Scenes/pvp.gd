extends Node2D

var ballScene:PackedScene = load("res://Scenes/ball.tscn")
var ball;
var size
var menu = load("res://Scenes/menu.tscn")
var pointScored := false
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
	if not pointScored and ball.position.x > size.x:
		pointScored = true
		Globals.score[0] += 1;
		Globals.ballDirection = Vector2(1,0.5).normalized()
		$AudioStreamPlayer2D.play()
	elif not pointScored and ball.position.x < 0:
		pointScored = true
		Globals.score[1] += 1;
		Globals.ballDirection = Vector2(-1,0.5).normalized()
		$AudioStreamPlayer2D.play()

func _on_audio_stream_player_2d_finished() -> void:
	get_tree().reload_current_scene()
		
		
