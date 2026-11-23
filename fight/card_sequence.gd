class_name CardSequence
extends Node2D

var cards: Array[Card]

func add_card(card: Card):
	cards.append(card)

func clear():
	cards.clear()

func shuffle():
	pass
