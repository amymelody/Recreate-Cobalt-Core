extends Node

static var card_library: CardLibrary = load("res://cards/card_library.tres")

var card_definitions: Dictionary[StringName, CardDefinition]
var deck: Deck = Deck.new()
var player_turn_active := false
var fight_input_enabled := false
var turn_count := 0
var victory := false

func _ready() -> void:
	card_definitions = card_library.get_sanitized_definitions()
	start_run()

func start_run():
	turn_count = 0
	victory = false
	# add starting cards
	deck.clear()
	deck.add_card(Card.new(card_definitions["Basic Shot"]))
	deck.add_card(Card.new(card_definitions["Basic Dodge"]))
	deck.add_card(Card.new(card_definitions["Basic Block"]))
	deck.add_card(Card.new(card_definitions["Block Shot"]))
	deck.add_card(Card.new(card_definitions["Shield Surge"]))
	deck.add_card(Card.new(card_definitions["Draw Shot"]))
	deck.add_card(Card.new(card_definitions["Scramble"]))
	deck.add_card(Card.new(card_definitions["Lunge"]))
	deck.add_card(Card.new(card_definitions["Multi Shot"]))
