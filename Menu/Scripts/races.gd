extends Control
signal race_selected(races)
@export var orc: Race
@export var human: Race
@export var elf: Race
func _on_elf_but_pressed() -> void:
	emit_signal("race_selected", elf)
	


func _on_orc_but_pressed() -> void:
	emit_signal("race_selected", orc)


func _on_hum_but_pressed() -> void:
	emit_signal("race_selected", human)
