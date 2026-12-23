extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
		$MarginContainer/HBoxContainer/Player1.text = str(Globals.score[0]) # Replace with function body.
		$MarginContainer/HBoxContainer/Player2.text = str(Globals.score[1])  # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
