extends Node2D
@onready var knob: Area2D = %knob
@onready var values_of_cards_in_deck: Label = %"values of cards in deck"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	values_of_cards_in_deck.text = str(Global.cards_in_deck["number"])


func _on_raise_pressed() -> void:
	print(Global.bust_line)
	Global.bust_line += knob.raise_bust_line_amount
