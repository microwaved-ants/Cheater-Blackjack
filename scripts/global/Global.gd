extends Node


var bust_line = 21
var end_transition = false
var cards_that_are_touching_mouse: Array
var suit: Array = ["clubs","spades","hearts","diamonds"]
var cards_in_deck: Dictionary = {
	"number": [1,7,8,3,10,9,1,4,7],
	"suits": ["hearts","clubs","hearts","diamonds","hearts","clubs","hearts","diamonds","diamonds"]
}
var is_tut_finished = false
var is_do_hickey_up = false

func randomize_cards():
	for i in range(randi_range(1,10)):
		cards_in_deck["number"].append(randi_range(1,10))
		cards_in_deck["suits"].append(suit.pick_random())
