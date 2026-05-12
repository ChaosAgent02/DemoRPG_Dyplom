extends Control

func _ready() -> void:
	pass # Replace with function body.
	$HBoxContainer/VBoxContainer/Spells.visible = false
	$HBoxContainer/Panel/Pages/SpPage.stats_selected.connect(_on_stats_selected)
	$HBoxContainer/Panel/Pages/RacePage.race_selected.connect(_on_race_selected)
	$HBoxContainer/Panel/Pages/ClassPage.class_selected.connect(_on_class_selected)
	
func _on_classes_pressed() -> void:
	$HBoxContainer/Panel/Pages/ClassPage.visible = true
	$HBoxContainer/Panel/Pages/RacePage.visible = false
	$HBoxContainer/Panel/Pages/SpPage.visible = false
	$HBoxContainer/Panel/Pages/NamePage.visible = false
	


func _on_races_pressed() -> void:
	$HBoxContainer/Panel/Pages/ClassPage.visible = false
	$HBoxContainer/Panel/Pages/RacePage.visible = true
	$HBoxContainer/Panel/Pages/SpPage.visible = false
	$HBoxContainer/Panel/Pages/NamePage.visible = false


func _on_specifications_pressed() -> void:
	$HBoxContainer/Panel/Pages/ClassPage.visible = false
	$HBoxContainer/Panel/Pages/RacePage.visible = false
	$HBoxContainer/Panel/Pages/SpPage.visible = true
	$HBoxContainer/Panel/Pages/NamePage.visible = false


func _on_spells_pressed() -> void:
	$HBoxContainer/Panel/Pages/ClassPage.visible = false
	$HBoxContainer/Panel/Pages/RacePage.visible = false
	$HBoxContainer/Panel/Pages/SpPage.visible = false
	$HBoxContainer/Panel/Pages/NamePage.visible = false


func _on_name_pressed() -> void:
	$HBoxContainer/Panel/Pages/ClassPage.visible = false
	$HBoxContainer/Panel/Pages/RacePage.visible = false
	$HBoxContainer/Panel/Pages/SpPage.visible = false
	$HBoxContainer/Panel/Pages/NamePage.visible = true

func _on_race_selected(r):
	GameState.race = r
	print("Race saved!: ", r.name)

func _on_class_selected(c):
	GameState.player_class = c
	print("Class saved!: ", c.name)

func _on_stats_selected(s):
	GameState.stats = s
	print("Stats saved!: ", s.strength, " ", s.agility, " ", s.constitution, " ", s.intelligence)

func _on_name_selected(n):
	GameState.player_name = n
	print("Name: ", n)


func _on_start_pressed() -> void:
	print (GameState.race)
	print (GameState.player_class)
	print (GameState.stats)
	if GameState.race == null or GameState.player_class == null or GameState.stats == null:
		print("Не всё выбрано!")
		return
	GameState.race.apply(GameState.stats)
	GameState.player_class.apply(GameState.stats)
	create_initial_save()
	get_tree().change_scene_to_file("res://Locations/Beach.tscn")
func create_initial_save():
	var path = "user://save_" + str(GameState.current_save_slot) + ".json"
	
	var save_data = {
		"date": Time.get_date_string_from_system(),
		"time": Time.get_time_string_from_system().left(5),
		"player_name": GameState.player_name,
		"race_path": GameState.race.resource_path,
		"class_path": GameState.player_class.resource_path,
		"stats": {
			"strength": GameState.stats.strength,
			"agility": GameState.stats.agility,
			"constitution": GameState.stats.constitution,
			"intelligence": GameState.stats.intelligence
		},
		"current_scene": "res://Locations/Beach.tscn",
		"player_x": 30.0,
		"player_y": 172.0
	}
	
	var file = FileAccess.open(path, FileAccess.WRITE)
	file.store_string(JSON.stringify(save_data))
