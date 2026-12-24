extends CharacterBody2D

var rng = RandomNumberGenerator.new()
var speed := 500
var impactSpeed := 50;
var direction = Globals.ballDirection
var size
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	size = get_viewport().get_visible_rect().size
	position = Vector2(size.x/2 , rng.randi_range(0,size.y))
	Globals.ballPos = position;
func _draw() -> void:
	draw_circle(Vector2.ZERO,25,Color.WHITE)
	draw_circle(Vector2.ZERO,26,Color.BLACK,false) # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	Globals.ballPos = position;
	var col = move_and_collide(direction * speed * delta)
	if col:
		$AudioStreamPlayer2D.play()
		direction = direction.bounce(col.get_normal()).normalized()
		speed = min(speed + impactSpeed, 1000.0)
