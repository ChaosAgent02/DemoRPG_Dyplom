extends CharacterBody2D
@onready var alvar_anim = $Alvar_anim
@onready var interaction_area = $InteractionArea
@onready var interaction_prompt = $InteractionPrompt

const FISHING_DURATION = 15.0
var fishing_timer = 0.0
var player_in_range = false
var current_player = null
var frozen_player = null
var is_fishing = true
var DialogPanel = preload("res://NPC/panel_container.tscn")
var dialogue_panel = null
var dialogue_active = false
var dialogue_data = {}

func _ready():
	start_fishing()
	load_dialogues()
func load_dialogues():
	var file = FileAccess.open("res://Dialogues/Alvar_dialogue.json", FileAccess.READ)
	if file == null:
		print("Ошибка: не найден файл диалогов")
		return
	var content = file.get_as_text()
	var json = JSON.new()
	if json.parse(content) != OK:
		print("Ошибка парсинга JSON: ", json.get_error_message())
		return
	var data = json.data
	dialogue_data = data.get("dialogs", {})
	print("Загружено диалогов: ", dialogue_data.size())
	
func start_fishing():
	is_fishing = true
	fishing_timer = FISHING_DURATION
	alvar_anim.play("Fishing")
	alvar_anim.frame = 0  # начинаем с первого кадра
	print("Начало рыбалки на 15 секунд")

func start_casting():
	is_fishing = false
	alvar_anim.play("fishing rod")
	alvar_anim.frame = 0
	print("Закидывание удочки")
	await alvar_anim.animation_finished
	print("Закидывание закончено, начинаем новую рыбалку")
	start_fishing()
	
func _process(delta):
	if player_in_range and Input.is_action_just_pressed("Interaction") and not dialogue_active:
		start_dialogue()
		return
	if dialogue_active:
		return
	if not is_fishing:
		return
	
	fishing_timer -= delta
	if fishing_timer <= 0.0:
		start_casting()
	fishing_timer -= delta
	if fishing_timer <= 0.0:
		start_casting()
		
func start_dialogue():
	if dialogue_data.is_empty():
		print("Нет загруженных диалогов")
		return
	dialogue_active = true
	if current_player:
		frozen_player = current_player 
		frozen_player.process_mode = Node.PROCESS_MODE_DISABLED
	dialogue_panel = DialogPanel.instantiate()
	var ui = get_tree().get_nodes_in_group("ui")[0]
	ui.add_child(dialogue_panel)
	var starting_id = "0"
	if GameState.events.get("alvar_has_talked", false) == true:
		starting_id = "7"
	dialogue_panel.start_dialogue(starting_id, dialogue_data)
	dialogue_panel.dialogue_finished.connect(_on_dialogue_finished)
func _on_dialogue_finished():
	dialogue_active = false
	dialogue_panel.queue_free()
	dialogue_panel = null
	if frozen_player:
		print("Диалог завершён! АНФРИИИИЗ")
		frozen_player.process_mode = Node.PROCESS_MODE_INHERIT
		frozen_player = null
		GameState.events["alvar_has_talked"] = true
func _on_interaction_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = true
		current_player = body
		interaction_prompt.visible = true
func _on_interaction_area_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = false
		current_player = null
		interaction_prompt.visible = false
