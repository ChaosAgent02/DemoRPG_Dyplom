extends Control
@onready var quest_list = $MarginContainer/HBoxContainer/LeftPanel/VBoxContainer/ScrollContainer/QuestList
@onready var quest_title = $MarginContainer/HBoxContainer/RightPanel/VBoxContainer/QuestTitle
@onready var quest_desc = $MarginContainer/HBoxContainer/RightPanel/VBoxContainer/QuestDescription
@onready var quest_reward = $MarginContainer/HBoxContainer/RightPanel/VBoxContainer/QuestReward
var quests_db: Dictionary = {}
func _ready():
	load_quests_database()
	visibility_changed.connect(_on_visibility_changed)
func load_quests_database():
	var file = FileAccess.open("res://Quests/Quests.json", FileAccess.READ)
	if file:
		var data = JSON.parse_string(file.get_as_text())
		if typeof(data) == TYPE_DICTIONARY:
			quests_db = data.get("quests", {})
			print("База квестов загружена. Количество: ", quests_db.size())
	else:
		print("Ошибка: Не удалось найти QuestsDatabase.json")
func update_quest_list():
	for child in quest_list.get_children():
		child.queue_free()
	quest_title.text = "Выберите квест"
	quest_desc.text = ""
	quest_reward.text = ""
	for event_key in GameState.events.keys():
		if event_key.begins_with("quest_") and GameState.events[event_key] == "active":
			if quests_db.has(event_key):
				create_quest_button(event_key)
func create_quest_button(quest_id: String):
	var btn = Button.new()
	btn.text = quests_db[quest_id]["title"]
	btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn.set_meta("quest_id", quest_id)
	btn.pressed.connect(_on_quest_button_pressed.bind(btn))
	quest_list.add_child(btn)
func _on_quest_button_pressed(btn: Button):
	var q_id = btn.get_meta("quest_id")
	var q_data = quests_db[q_id]
	quest_title.text = q_data["title"]
	quest_desc.text = q_data["description"]
	if q_data.has("reward"):
		quest_reward.text = "Награда: " + q_data["reward"]
	else:
		quest_reward.text = ""
func _on_visibility_changed():
	if visible:
		update_quest_list()
func _on_back_button_pressed() -> void:
	visible = false
	get_parent().get_node("PanelContainer").visible = true
