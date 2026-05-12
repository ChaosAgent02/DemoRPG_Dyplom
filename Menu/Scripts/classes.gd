extends Control
signal class_selected(classes)
@export var wizard: PlayerClass
@export var warrior: PlayerClass
@export var paladin: PlayerClass


func _on_pal_but_pressed() -> void:
	emit_signal("class_selected", paladin)


func _on_wiz_but_pressed() -> void:
	emit_signal("class_selected", wizard)


func _on_war_but_pressed() -> void:
	emit_signal("class_selected", warrior)
