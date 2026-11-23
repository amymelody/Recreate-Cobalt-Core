extends Node

static var card_definitions_res: CardDefinitions = load("res://cards/card_definitions.tres")

var card_definitions: Dictionary[StringName, CardDefinition]
var deck: Deck = Deck.new()
var fight_input_enabled := false

func _ready() -> void:
	card_definitions = card_definitions_res.get_sanitized_definitions()
	start_run()

func start_run():
	# add starting cards
	deck.clear()
	deck.add_card(Card.new(card_definitions["Basic Shot"]))
	deck.add_card(Card.new(card_definitions["Basic Dodge"]))
	deck.add_card(Card.new(card_definitions["Basic Block"]))
