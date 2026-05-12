extends CanvasLayer

func _ready():
	visible = false
func _unhandled_input(event):
	if event.is_action_pressed("toggle_menu"):
		if GameState.can_pause == false:
			return
		visible = !visible
		get_tree().paused = visible

func _on_save_button_pressed() -> void:
	if GameState.current_save_slot == -1: return
	var path = "user://save_" + str(GameState.current_save_slot) + ".json"
	var p_x = 0.0
	var p_y = 0.0
	var player = get_tree().get_first_node_in_group("Player")
	if player:
		p_x = player.global_position.x
		p_y = player.global_position.y
		print("Игрок УСПЕШНО НАЙДЕН! Записываем координаты: X=", p_x, " Y=", p_y)
	else:
		print("ОШИБКА: Игрок НЕ найден в группе 'Player'! Записываем нули.")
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
		"current_scene": get_tree().current_scene.scene_file_path,
		"player_x": p_x,
		"player_y": p_y,
		"events": GameState.events
	}
	var file = FileAccess.open(path, FileAccess.WRITE)
	file.store_string(JSON.stringify(save_data))
	print("Игра успешно сохранена в слот №", GameState.current_save_slot)
	visible = false
	get_tree().paused = false
func _on_options_button_pressed() -> void:
	pass # Replace with function body.

func _on_inventory_button_pressed() -> void:
	pass # Replace with function body.

func _on_quit_button_pressed() -> void:
	GameState.can_pause = false
	get_tree().paused = false
	visible = false
	get_tree().change_scene_to_file("res://Menu/Main_menu.tscn")


func _on_quests_button_pressed() -> void:
	$QuestMenu.visible = true
	$PanelContainer.visible = false
