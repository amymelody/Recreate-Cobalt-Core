class_name Shield
extends AmountAction

class Parser:
	extends AmountActionParser

	func create(split_string: PackedStringArray, source_ship: Ship, source_part: ShipPart) -> Action:
		return Shield.new(source_ship, source_part, get_amount(split_string))

static var shield_intent_scene := load("res://visuals/intents/shield_intent.tscn")
	
func _get_intent_visual_scene() -> PackedScene:
	return shield_intent_scene

func perform():
	if source_ship == null:
		printerr("Cannot perform Shield without source ship")
	else:
		source_ship.set_shield(source_ship._shield + amount)
	completed.emit()
