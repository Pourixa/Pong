extends CharacterBody2D

@export var playerColor:Color = Color.RED; 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Line2D.default_color = playerColor; # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
