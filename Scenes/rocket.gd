extends CharacterBody2D

@export var playerColor:Color = Color.RED; 
@export var upAction:String;
@export var downAction:String;
@export var x:int;
var speed = 500;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Line2D.default_color = playerColor; 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	velocity = Vector2(0,Input.get_axis(upAction,downAction) * speed)
	position.x = x 
	move_and_slide()
