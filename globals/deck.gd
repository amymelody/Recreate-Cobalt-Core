class_name Deck
extends RefCounted

var cards: Array[Card]

func add_card(card: Card):
	cards.append(card)

func clear():
	cards.clear()
