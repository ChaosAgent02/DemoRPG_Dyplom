extends Control
signal stats_selected(stats)

var pow_num = 10
var dex_num = 10
var con_num = 10
var int_num = 10
# Called when the node enters the scene tree for the first time.

var stats = {
	"Power": {
		"path": "VBoxContainer/Power",
		"label": "PowNum",
		"plus": "PowPlus",
		"min": "PowMin",
		"var": "pow_num"
	},
	"Dexterity": {
		"path": "VBoxContainer/Dexterity",
		"label": "DexNum",
		"plus": "DexPlus",
		"min": "DexMin",
		"var": "dex_num"
	},
	"Constitution": {
		"path": "VBoxContainer/Constitution",
		"label": "ConNum",
		"plus": "ConPlus",
		"min": "ConMin",
		"var": "con_num"
	},
	"Intelligence": {
		"path": "VBoxContainer/Intelligence",
		"label": "IntNum",
		"plus": "IntPlus",
		"min": "IntMin",
		"var": "int_num"
	}
}

func _ready() -> void:
	for stat_name in stats:
		var stat = stats[stat_name]
		var label = get_node(stat["path"] + "/" + stat["label"])
		var current_value = get(stat["var"])
		label.text = str(current_value)

func update_stat(stat_name: String, operation: String) -> void:
	var stat = stats[stat_name]
	var label = get_node(stat["path"] + "/" + stat["label"])
	var Plusbutton = get_node(stat["path"] + "/" + stat["plus"])
	var Minbutton = get_node(stat["path"] + "/" + stat["min"])
	var current_value = get(stat["var"])
	match operation:
		"plus":
			if current_value < 18:
				current_value += 1
				set(stat["var"], current_value)
				label.text = str(current_value)
				Minbutton.disabled = false
				if current_value >= 18:
					Plusbutton.disabled = true
			else:
				Plusbutton.disabled = true
		"min":
			if current_value > 8:
				current_value -= 1
				set(stat["var"], current_value) 
				label.text = str(current_value)
				Plusbutton.disabled = false
				if current_value <= 8:
					Minbutton.disabled = true
			else:
				Minbutton.disabled = true

func _on_pow_plus_pressed() -> void:
	update_stat("Power", "plus")


func _on_pow_min_pressed() -> void:
	update_stat("Power", "min")


func _on_dex_min_pressed() -> void:
	update_stat("Dexterity", "min")
	

func _on_dex_plus_pressed() -> void:
	update_stat("Dexterity", "plus")
	
func _on_con_min_pressed() -> void:
	update_stat("Constitution", "min")

func _on_con_plus_pressed() -> void:
	update_stat("Constitution", "plus")


func _on_int_min_pressed() -> void:
	update_stat("Intelligence", "min")


func _on_int_plus_pressed() -> void:
	update_stat("Intelligence", "plus")

func confirm_stats():
	var s = Stats.new()
	s.strength = pow_num
	s.agility = dex_num
	s.constitution = con_num
	s.intelligence = int_num
	emit_signal("stats_selected",s)


func _on_confirm_pressed() -> void:
	confirm_stats()
