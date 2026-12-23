extends Area2D

var rng = RandomNumberGenerator.new()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var size: Vector2 = get_viewport().get_visible_rect().size
	position = Vector2(size.x/2 , rng.randi_range(0,size.y))
	
func _draw() -> void:
	draw_circle(Vector2.ZERO,25,Color.WHITE)
	draw_circle(Vector2.ZERO,26,Color.BLACK,false) # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
