extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_ng_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/Load.tscn")


func _on_settings_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/Settings.tscn")
