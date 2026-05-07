extends Resource
class_name Race

@export var name:String

@export var strength_bonus: int = 0
@export var agility_bonus: int = 0
@export var constitution_bonus: int = 0
@export var intelligence_bonus: int = 0

@export var sprite_frames: SpriteFrames

func apply(stats):
	stats.strength += strength_bonus
	stats.agility += agility_bonus
	stats.constitution += constitution_bonus
	stats.intelligence += intelligence_bonus
