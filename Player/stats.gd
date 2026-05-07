extends Resource
class_name Stats
@export var strength: int = 8
@export var agility: int = 8 
@export var constitution: int = 8
@export var intelligence: int = 8

func get_max_hp() -> int:
	return 10 + constitution * 10
func get_max_mana() -> int: 
	return 5 + intelligence * 10
