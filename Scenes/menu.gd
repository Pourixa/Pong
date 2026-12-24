extends Control

var pvp:PackedScene = load("res://Scenes/pvp.tscn")
var pve:PackedScene = load("res://Scenes/pve.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	Globals.score = [0,0]
	Globals.ballDirection = Vector2(1,0.5).normalized()
	get_tree().change_scene_to_packed(pve)

func _on_button_2_pressed() -> void:
	Globals.score = [0,0]
	Globals.ballDirection = Vector2(1,0.5).normalized()
	get_tree().change_scene_to_packed(pvp)
	 # Replace with function body.
 # Replace with function body.
