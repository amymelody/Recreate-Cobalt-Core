class_name Shield
extends AmountAction

class Parser:
	extends ActionParser
	
	func validate(split_string: PackedStringArray) -> bool:
		return AmountAction.validate_split_string(split_string)

	func create(split_string: PackedStringArray) -> Action:
		return null

static var shield_intent_scene := load("res://visuals/intents/shield_intent.tscn")
	
func _get_intent_visual_scene() -> PackedScene:
	return shield_intent_scene

func perform():
	if source_ship == null:
		printerr("Cannot perform Shield without source ship")
	else:
		source_ship.set_shield(source_ship._shield + amount)
	completed.emit()
