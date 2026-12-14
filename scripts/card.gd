extends Node2D
@onready var number_ui: Label = %number
@onready var suit_ui: AnimatedSprite2D = %suit
@onready var card_sfx: AudioStreamPlayer = %"card sfx"


var suit = Global.cards_in_deck["suits"].pick_random()
var number = Global.cards_in_deck["number"].pick_random()
var callback_position: Vector2
var is_infront_of_other_cards: Array

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	card_sfx.pitch_scale = randf_range(0.9,1.1)
	card_sfx.play()
	randomize()
	EventBus.card_end_transition.connect(end_transition)
	EventBus.hide_cards.connect(hide_cards)
	EventBus.show_cards.connect(show_cards)
	number_ui.text = str(number)
	suit_ui.animation = suit
	Global.cards_in_deck["suits"].erase(suit)
	Global.cards_in_deck["number"].erase(number)
	callback_position = global_position
	print(Global.cards_in_deck)
	var tween = get_tree().create_tween()
	global_position.y += 250
	tween.tween_property(self,"global_position:y", global_position.y - 250,randf_range(0.4,0.6)).set_trans(Tween.TRANS_CIRC)


func show_cards():
	var tween = get_tree().create_tween()
	tween.tween_property(self,"global_position:y", callback_position.y,0.25).set_trans(Tween.TRANS_CIRC)



func hide_cards():
	var tween = get_tree().create_tween()
	tween.tween_property(self,"global_position:y", global_position.y + 200,0.25).set_trans(Tween.TRANS_CIRC)

func end_transition():
	var tween = get_tree().create_tween()
	tween.tween_property(self,"global_position:y", global_position.y + 500,0.25).set_trans(Tween.TRANS_CIRC)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.end_transition == true:
		EventBus.card_end_transition.emit()
