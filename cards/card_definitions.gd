class_name CardDefinitions
extends Resource

@export var cards: Array[CardDefinition]

func get_sanitized_definitions() -> Dictionary[StringName, CardDefinition]:
	var definitions: Dictionary[StringName, CardDefinition]
	for definition in cards:
		if definitions.has(definition.name):
			printerr("Card already defined with name " + definition.name)
			continue
		
		if !definition.validate():
			printerr("Invalid definition for card " + definition.name)
			continue
		
		definitions[definition.name] = definition
	
	return definitions
