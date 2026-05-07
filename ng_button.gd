extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func on_Ng_button_pressed():
	get_tree().change_scene_to_file("res://Menu/Load.tscn")
