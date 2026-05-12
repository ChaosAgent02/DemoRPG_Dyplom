extends PanelContainer

@onready var portrait = $MarginContainer/HBoxContainer/TextureRect
@onready var npc_name = $MarginContainer/HBoxContainer/VBoxContainer/NPC_name
@onready var npc_text = $MarginContainer/HBoxContainer/VBoxContainer/NPC_text
@onready var options_container = $MarginContainer/HBoxContainer/VBoxContainer/OptionsContainer

signal dialogue_finished

var current_dialogue_id = "0"
var dialogue_data = {}

func _ready():
	visible = false
	var portrait_texture = load("res://Assets/AlvarPhoto2.jpg")
	if portrait_texture:
		portrait.texture = portrait_texture
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_CENTERED
	npc_name.text = "Альвар Рыбак"
	
	var test_data = load_dialogues_from_file("res://Dialogues/Alvar_dialogue.json")
	if test_data.size() > 0:
		print("Загружено диалогов: ", test_data.size())
		print("Ключи: ", test_data.keys())
	else:
		print("Не удалось загрузить диалоги")
func load_dialogues_from_file(file_path: String) -> Dictionary:
	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		print("Ошибка: не удалось открыть файл ", file_path)
		return {}
	var content = file.get_as_text()
	var json = JSON.new()
	if json.parse(content) != OK:
		print("Ошибка парсинга JSON: ", json.get_error_message())
		return {}
	var data = json.data
	return data.get("dialogs", {})

func start_dialogue(start_id: String, data: Dictionary):
	dialogue_data = data
	current_dialogue_id = start_id
	if not dialogue_data.has(current_dialogue_id):
		print("Ошибка: ID диалога ", current_dialogue_id, " не найден!")
		print("Доступные ID: ", dialogue_data.keys())
		return
	show_current_dialogue()
	visible = true

func show_current_dialogue():
	if not dialogue_data.has(current_dialogue_id):
		print("Ошибка: ID ", current_dialogue_id, " не найден в dialogue_data")
		return
	var dialogue = dialogue_data[current_dialogue_id]
	npc_text.text = dialogue["npc_text"]
	for child in options_container.get_children():
		child.queue_free()
	for option in dialogue["options"]:
		var button = Button.new()
		button.text = option["text"]
		button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		button.set_meta("next_dialog", str(option["next_id"]))
		if option.has("action"):
			button.set_meta("action", option["action"])
		button.pressed.connect(_on_option_selected.bind(button))
		options_container.add_child(button)

func _on_option_selected(button: Button):
	if button.has_meta("action"):
		var action_name = button.get_meta("action")
		GameState.set_event(action_name, "active") 
		print("Новый квест получен: ", action_name)
	var next_id = button.get_meta("next_dialog")
	if next_id == "-1":
		finish_dialogue()
	else:
		current_dialogue_id = next_id
		show_current_dialogue()

func finish_dialogue():
	visible = false
	dialogue_finished.emit()
