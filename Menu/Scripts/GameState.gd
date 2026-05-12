extends Node
var race:Race
var player_class: PlayerClass
var stats: Stats
var player_name: String
var current_save_slot: int = -1
var player_x: float = 30.0
var player_y: float = 172.0
var can_pause: bool = false
var events: Dictionary = {}
func update_position(new_pos: Vector2):
	player_x = new_pos.x
	player_y = new_pos.y
	print("Позиция в GameState обновлена: ", new_pos)
func set_event(event_name: String, value):
	events[event_name] = value
	print("Событие '", event_name, "' обновлено: ", value)
func reset_state():
	var saved_slot = current_save_slot
	race = null
	player_class = null
	stats = null
	player_name = ""
	current_save_slot = -1
	player_x = 30.0
	player_y = 172.0
	events.clear()
	print("GameState успешно сброшен для новой игры")
	current_save_slot = saved_slot
	print("GameState сброшен, слот №", current_save_slot, " сохранен.")
