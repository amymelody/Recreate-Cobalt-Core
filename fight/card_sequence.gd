class_name CardSequence
extends Node2D

var cards: Array[Card]
var shuffle_rng := RandomNumberGenerator.new()

func is_empty() -> bool:
	return cards.is_empty()

func add_card(card: Card):
	cards.append(card)

func shuffle():
	# Fisher-Yates shuffle
	for i in range(cards.size() - 1, 0, -1):
		var swap_i = shuffle_rng.randi_range(0, i)
		var temp = cards[i]
		cards[i] = cards[swap_i]
		cards[swap_i] = temp

func move_card_to(card: Card, other_sequence: CardSequence) -> bool:
	var index = cards.find(card)
	if index < 0:
		printerr("Cannot move card '" + card.name + "' because it does not exist in this sequence")
		return false
	
	cards.remove_at(index)
	other_sequence.add_card(card)
	return true

func move_last_card_to(other_sequence: CardSequence):
	var last = cards.size() - 1
	var card = cards[last]
	cards.remove_at(last)
	other_sequence.add_card(card)

func clear():
	cards.clear()

func move_all_cards_to(other_sequence: CardSequence):
	for card in cards:
		other_sequence.add_card(card)
	
	clear()
