extends Node2D
@onready var hit_ui: Button = %HIT
@onready var hand_total_ui: Label = %"hand total"
@onready var do_hickey_cheater_device: Node2D = %"do-hickey cheater device"
@onready var grab_do_hickey: Button = %"grab do hickey"
@onready var you_win_or_lose: Label = %"YOU win or lose"
@onready var enemy_move_ui: Label = %"enemy move"
@onready var reason_for_lose_win: Label = %"reason for lose_win"
@onready var stand_ui: Button = %stand
@onready var enemy_s_score: Label = %"enemy's score"


var card = preload("res://scenes/card.tscn")
var card_x_offset = 0
var do_hickey_up = false
var hand_total = 0
var enemy_hand_total = 0
var player_stand = false
var enemy_stand = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_left_ui_animation(enemy_s_score)
	start_ui_animation(hit_ui)
	start_ui_animation(stand_ui)
	start_ui_animation(grab_do_hickey)
	start_ui_animation(hand_total_ui)
	enemy_move_ui.modulate.a = 0
	for i in range(2):
		enemy_spawn_card()
	print(enemy_hand_total)
	EventBus.turn_finished.connect(_on_turn_finished)
	EventBus.your_turn.connect(_on_your_turn_finished)
	for i in range(2):
		spawn_card()
		
func start_left_ui_animation(node):
	var tween = get_tree().create_tween()
	node.global_position.x -= 500
	tween.tween_property(node,"global_position:x",node.global_position.x + 500,randf_range(0.4,0.6)).set_trans(Tween.TRANS_CIRC)

func start_ui_animation(node):
	var tween = get_tree().create_tween()
	node.global_position.x += 500
	tween.tween_property(node,"global_position:x",node.global_position.x - 500,randf_range(0.4,0.6)).set_trans(Tween.TRANS_CIRC)
func end_ui_animation(node):
	var tween = get_tree().create_tween()
	tween.tween_property(node,"global_position:x",node.global_position.x + 500,randf_range(0.4,0.6)).set_trans(Tween.TRANS_CIRC)
func end_left_ui_animation(node):
	var tween = get_tree().create_tween()
	tween.tween_property(node,"global_position:x",node.global_position.x - 800,randf_range(0.4,0.6)).set_trans(Tween.TRANS_CIRC)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	enemy_s_score.text = "Enemy's Score: " + str(enemy_hand_total) + "/" + str(Global.bust_line)
	hand_total_ui.text = str(hand_total) + "/" + str(Global.bust_line)
	if Global.cards_in_deck["number"] == null:
		print("cards shuffled")
		Global.randomize_cards()


func spawn_card():
	if Global.cards_in_deck["number"] == []:
		print("cards shuffled")
		Global.randomize_cards()
	var card_instance = card.instantiate()
	hand_total += card_instance.number
	card_instance.global_position = Vector2(150 + card_x_offset,500 + randi_range(2,-2))
	card_instance.rotation_degrees = randf_range(1.0,-1.0)
	add_child(card_instance)
	card_x_offset += 125
	hand_total_ui.text = str(hand_total) + "/" + str(Global.bust_line)
	if hand_total > Global.bust_line:
		you_lose("YOU BUSTED")


func _on_hit_pressed() -> void:
	var tween = get_tree().create_tween()
	spawn_card()
	player_stand = false
	EventBus.turn_finished.emit()
	if do_hickey_up == true:
		do_hickey_up = false
		tween.tween_property(do_hickey_cheater_device,"global_position:y",850,0.5).set_trans(Tween.TRANS_CIRC)
		EventBus.show_cards.emit()


func _on_grab_do_hickey_pressed() -> void:
	var tween = get_tree().create_tween()
	if do_hickey_up == false:
		do_hickey_up = true
		Global.is_do_hickey_up = true
		tween.tween_property(do_hickey_cheater_device,"global_position:y",400,0.5).set_trans(Tween.TRANS_CIRC)
		EventBus.hide_cards.emit()
	elif do_hickey_up == true:
		do_hickey_up = false
		Global.is_do_hickey_up = false
		tween.tween_property(do_hickey_cheater_device,"global_position:y",850,0.5).set_trans(Tween.TRANS_CIRC)
		EventBus.show_cards.emit()


func _on_timer_timeout() -> void:
	pass # Replace with function body.


func _on_turn_finished():
	hit_ui.disabled = true
	grab_do_hickey.disabled = true
	_enemy_ai_easy()
	if enemy_stand == true and player_stand == true and enemy_hand_total > hand_total:
		you_lose("Enemy was closer to " + str(Global.bust_line))
	elif enemy_stand == true and player_stand == true and enemy_hand_total < hand_total:
		you_win("You were was closer to " + str(Global.bust_line))

func _on_your_turn_finished():
	hit_ui.disabled = false
	grab_do_hickey.disabled = false
	if enemy_stand == true and player_stand == true and enemy_hand_total > hand_total:
		player_stand = false
		you_lose("Enemy was closer to " + str(Global.bust_line))
	elif enemy_stand == true and player_stand == true and enemy_hand_total < hand_total:
		player_stand = false
		you_win("You were was closer to " + str(Global.bust_line))
		

func enemy_spawn_card():
	if Global.cards_in_deck["number"] == []:
		print("cards shuffled")
		Global.randomize_cards()
	var picked_card_number
	var picked_card_suit
	picked_card_number = Global.cards_in_deck["number"].pick_random()
	picked_card_suit = Global.cards_in_deck["suits"].pick_random()
	enemy_hand_total += picked_card_number
	Global.cards_in_deck["number"].erase(picked_card_number)
	Global.cards_in_deck["suits"].erase(picked_card_suit)


func _enemy_ai_easy():
	var actions = ["hit","stand"]
	var action_selected = actions.pick_random()
	if action_selected == "hit":
		print("hit")
		enemy_stand = false
		enemy_spawn_card()
		display_enemy_move("Enemy Hit")
	elif action_selected == "stand":
		print("stand")
		display_enemy_move("Enemy Stand")
		enemy_stand = true
	if enemy_hand_total > Global.bust_line:
		you_win("enemy busted")
	EventBus.your_turn.emit()

func you_win(reason):
	Global.end_transition = true
	you_win_or_lose.visible = true
	reason_for_lose_win.visible = true
	reason_for_lose_win.text = reason
	you_win_or_lose.text = "YOU WIN"
	end_ui_animation(hit_ui)
	end_ui_animation(stand_ui)
	end_ui_animation(grab_do_hickey)
	end_ui_animation(hand_total_ui)
	end_left_ui_animation(enemy_s_score)
	EventBus.card_end_transition.emit()
	await get_tree().create_timer(3).timeout
	end_left_ui_animation(you_win_or_lose)
	end_left_ui_animation(reason_for_lose_win)
	await get_tree().create_timer(0.6).timeout
	get_tree().change_scene_to_file("res://scenes/start_screen.tscn")
func you_lose(reason):
	Global.end_transition = true
	you_win_or_lose.visible = true
	reason_for_lose_win.visible = true
	reason_for_lose_win.text = reason
	you_win_or_lose.text = "YOU LOSE"
	end_ui_animation(hit_ui)
	end_ui_animation(stand_ui)
	end_ui_animation(grab_do_hickey)
	end_ui_animation(hand_total_ui)
	end_left_ui_animation(enemy_s_score)
	EventBus.card_end_transition.emit()
	await get_tree().create_timer(3).timeout
	end_left_ui_animation(you_win_or_lose)
	end_left_ui_animation(reason_for_lose_win)
	await get_tree().create_timer(0.6).timeout
	get_tree().change_scene_to_file("res://scenes/start_screen.tscn")


func display_enemy_move(move):
	enemy_move_ui.text = move
	enemy_move_ui.modulate.a = 1
	var tween = get_tree().create_tween()
	tween.tween_property(enemy_move_ui,"modulate:a",0,2)

func _on_stand_pressed() -> void:
	player_stand = true
	EventBus.turn_finished.emit()
