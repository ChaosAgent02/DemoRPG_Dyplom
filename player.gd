extends CharacterBody2D
@export var stats: Stats
@export var race: Race
@export var player_class: PlayerClass
const SPEED = 120.0
@onready var animated_sprite : AnimatedSprite2D = $AnimatedSprite2D
var last_direction := "Down"
var current_hp: int
var current_mana: int
func _ready ():
	add_to_group("Player")
	GameState.can_pause = true
	if GameState.stats == null:
		push_error("Нет данных персонажа!")
		return
	stats = GameState.stats.duplicate()
	race = GameState.race
	player_class = GameState.player_class
	if race and race.sprite_frames:
		animated_sprite.sprite_frames = race.sprite_frames
	current_hp = stats.get_max_hp()
	current_mana = stats.get_max_mana()
	print("FINAL STATS:")
	print("STR:", stats.strength)
	print("AGI:", stats.agility)
	print("CON:", stats.constitution)
	print("INT:", stats.intelligence)
	print ("HP: ", current_hp)
	print ("MANA: ", current_mana)
	global_position = Vector2(GameState.player_x, GameState.player_y)
func _physics_process(delta: float) -> void:
	var input_direction := Input.get_vector("Left", "Right", "Up", "Down")
	velocity = input_direction * SPEED
	update_animation(input_direction)
	move_and_slide()

func update_animation(direction: Vector2) -> void:
	if direction == Vector2.ZERO:
		animated_sprite.play("Walk_" + last_direction)
		animated_sprite.frame = 0
		animated_sprite.stop()
		return
	
	if abs(direction.x) > abs(direction.y):
		# Горизонтальное движение
		if direction.x > 0:
			animated_sprite.play("Walk_Right")
			last_direction = "Right"
		else:
			animated_sprite.play("Walk_Left")
			last_direction = "Left"
	else:
		# Вертикальное движение
		if direction.y > 0:
			animated_sprite.play("Walk_Down")
			last_direction = "Down"
		else:
			animated_sprite.play("Walk_Up")
			last_direction = "Up"
