extends Control
const SAVE_DIR = "user://"
@onready var slots = [
	$Panel/VBoxContainer/Button,
	$Panel/VBoxContainer/Button2,
	$Panel/VBoxContainer/Button3,
	$Panel/VBoxContainer/Button4
]
@onready var del_button = $Panel/DelButton
@onready var back_button = $Panel/BackButton
@onready var new_game_button = $Panel/NewGameButton 
@onready var load_button = $Panel/LoadButton
var selected_slot = -1
func _ready() -> void:
	update_ui()
	new_game_button.disabled = true
	load_button.disabled = true
	for i in range(slots.size()):
		slots[i].pressed.connect(_on_slot_pressed.bind(i))
	if not del_button.pressed.is_connected(_on_del_button_pressed):
		del_button.pressed.connect(_on_del_button_pressed)
		
func _on_slot_pressed(index: int):
	selected_slot = index
	GameState.current_save_slot = index
	var path = SAVE_DIR + "save_" + str(index) + ".json"
	var has_save = FileAccess.file_exists(path)
	new_game_button.disabled = false
	load_button.disabled = !has_save
	update_ui()
func update_ui():
	for i in range(slots.size()):
		var path = SAVE_DIR + "save_" + str(i) + ".json"
		var date_label = slots[i].get_node("Label")
		var time_label = slots[i].get_node("Label2")
		if i == selected_slot:
			slots[i].modulate = Color(1,1,0.5)
		else:
			slots[i].modulate = Color(1, 1, 1)
		if FileAccess.file_exists(path):
			# Читаем JSON, чтобы достать Дату и Время
			var file = FileAccess.open(path, FileAccess.READ)
			var data = JSON.parse_string(file.get_as_text())
			if typeof(data) == TYPE_DICTIONARY:
				date_label.text = data.get("date", "Слот занят")
				time_label.text = data.get("time", "")
		else:
			date_label.text = "Пустой слот"
			time_label.text = ""
func load_game(path: String):
	var file = FileAccess.open(path, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	if typeof(data) == TYPE_DICTIONARY:
		print("Игра загружается...")
		GameState.player_name = data.get("player_name", "Неизвестный")
		var r_path = data.get("race_path", "")
		if r_path != "" and ResourceLoader.exists(r_path):
			GameState.race = load(r_path)
		var c_path = data.get("class_path", "")
		if c_path != "" and ResourceLoader.exists(c_path):
			GameState.player_class = load(c_path)
		var s_data = data.get("stats", {})
		var new_stats = Stats.new()
		new_stats.strength = s_data.get("strength", 8)
		new_stats.agility = s_data.get("agility", 8)
		new_stats.constitution = s_data.get("constitution", 8)
		new_stats.intelligence = s_data.get("intelligence", 8)
		GameState.stats = new_stats
		GameState.player_x = data.get("player_x", 30.0)
		GameState.player_y = data.get("player_y", 172.0)
		GameState.events = data.get("events", {})
		var next_scene = data.get("current_scene", "res://Locations/Beach.tscn")
		get_tree().change_scene_to_file(next_scene)
func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/Main_menu.tscn")


func _on_del_button_pressed() -> void:
	if selected_slot == -1:
		print("Сначала выделите слот для удаления!")
		return
	var path = SAVE_DIR + "save_" + str(selected_slot) + ".json"
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)
		print("Сохранение в слоте №", selected_slot, " удалено!")
	selected_slot = -1
	update_ui()


func _on_load_button_pressed() -> void:
	if selected_slot != -1:
		var path = SAVE_DIR + "save_" + str(selected_slot) + ".json"
		load_game(path)


func _on_new_game_button_pressed() -> void:
	if selected_slot != -1:
		GameState.reset_state()
		get_tree().change_scene_to_file("res://Menu/CharacterCreate.tscn")
