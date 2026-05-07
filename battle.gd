extends Control

signal textbox_closed

@export var enemy: Resource = null

var current_player_health = 0
var current_enemy_health = 0
var is_defending = false

func _ready() -> void:
	set_health($EnemyContainer/ProgressBar, enemy.health, enemy.health)
	set_health($PlayerContainer/ProgressBar, State.current_health, State.max_health)
	setup_enemy_animation()
	current_player_health = State.current_health
	current_enemy_health = enemy.health
	$TextBox.hide()
	$ActionsPanel.hide()
	display_text("%s преграждает дорогу!" % enemy.name)
	await textbox_closed
	$ActionsPanel.show()
	pass

func setup_enemy_animation() -> void:
	var animated_sprite = $EnemyContainer/Enemy
	animated_sprite.play("idle")
	await animated_sprite.animation_finished
	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_accept") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and $TextBox.visible :
		$TextBox.hide() 
		textbox_closed.emit()
	pass

func display_text(text):
	$ActionsPanel.hide()
	$TextBox.show()
	$TextBox/Label.text = text
	pass

func set_health(progress_bar, health, max_health) -> void:
	progress_bar.value = health
	progress_bar.max_value = max_health
	progress_bar.get_node("Label").text = "HP:%d/%d" % [health, max_health]
	pass

func _on_evaison_pressed() -> void:
	is_defending = true
	display_text("Вы готовитесь уклоняться")
	await textbox_closed
	enemy_turn()
	pass 

func _on_attack_pressed() -> void:
	display_text("Вы взмахиваете своим оружием")
	await textbox_closed
	current_enemy_health = max(0, current_enemy_health - State.damage)
	set_health($EnemyContainer/ProgressBar, current_enemy_health, enemy.health)
	var animated_sprite = $EnemyContainer/Enemy
	var hero_sprite = $PlayerContainer/Player
	hero_sprite.speed_scale = 4.0
	hero_sprite.sprite_frames.set_animation_loop("attack", false)
	hero_sprite.play("attack")
	await hero_sprite.animation_finished
	
	animated_sprite.sprite_frames.set_animation_loop("hit", false)
	animated_sprite.play("hit")
	await animated_sprite.animation_finished
	
	display_text("Вы нанесли %d урона" % State.damage)
	await textbox_closed
	
	hero_sprite.sprite_frames.set_animation_loop("idle", true)
	hero_sprite.play("idle")
	
	if current_enemy_health > 0:
		animated_sprite.sprite_frames.set_animation_loop("idle", true)
		animated_sprite.play("idle")
		enemy_turn()
	else:
		animated_sprite.sprite_frames.set_animation_loop("death", false)
		animated_sprite.play("death")
		await animated_sprite.animation_finished
		$ActionsPanel.hide()
		display_text("%s повержен!" % enemy.name)
		await textbox_closed
		get_tree().quit()
		pass
		
func enemy_turn():
	var animated_sprite = $EnemyContainer/Enemy
	display_text("%s атакует в ответ" % enemy.name)
	await textbox_closed
	
	animated_sprite.sprite_frames.set_animation_loop("attack", false)
	animated_sprite.play("attack")
	await animated_sprite.animation_finished
	animated_sprite.sprite_frames.set_animation_loop("idle", true)
	animated_sprite.play("idle")
	
	if is_defending:
			is_defending = false
			var halved_damage = enemy.damage/2
			current_player_health = max(0, current_player_health - halved_damage)
			set_health($PlayerContainer/ProgressBar, current_player_health, State.max_health)
			display_text("%s нанёс %d урона" % [enemy.name, halved_damage])
			await textbox_closed
	else:
		current_player_health = max(0, current_player_health - enemy.damage)
		set_health($PlayerContainer/ProgressBar, current_player_health, State.max_health)
		display_text("%s нанёс %d урона" % [enemy.name, enemy.damage])
		await textbox_closed
	if current_player_health == 0:
				display_text("Вы погибли")
				await textbox_closed
				get_tree().quit()
	$ActionsPanel.show()
	pass


func _on_magic_pressed() -> void:
	var hero_sprite = $PlayerContainer/Player
	hero_sprite.speed_scale = 2.0
	hero_sprite.sprite_frames.set_animation_loop("magic", false)
	hero_sprite.play("magic")
	await hero_sprite.animation_finished
	hero_sprite.sprite_frames.set_animation_loop("idle", true)
	hero_sprite.play("idle")
	enemy_turn()
	pass
