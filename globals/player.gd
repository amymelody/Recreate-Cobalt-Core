extends Node

static var card_definitions_res: CardDefinitions = load("res://cards/card_definitions.tres")

var card_definitions: Dictionary[StringName, CardDefinition]

var fight_input_enabled := false

func _ready() -> void:
	card_definitions = card_definitions_res.get_sanitized_definitions()
	for name in card_definitions.keys():
		print(name)
