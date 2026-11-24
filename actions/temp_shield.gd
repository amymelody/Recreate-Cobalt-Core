class_name TempShield
extends AmountAction

class Parser:
	extends AmountActionParser

	func create(split_string: PackedStringArray, source_ship: Ship) -> Action:
		return TempShield.new(source_ship, null, get_amount(split_string))

static var icon_texture: Texture2D = load("res://visuals/temp_shield.png")
func get_icon() -> Texture2D:
	return icon_texture

#static var shield_intent_scene := load("res://visuals/intents/shield_intent.tscn")
	
#func _get_intent_visual_scene() -> PackedScene:
#	return shield_intent_scene

func perform():
	if source_ship == null:
		printerr("Cannot perform TempShield without source ship")
	else:
		source_ship.set_temp_shield(source_ship._temp_shield + get_amount())
	completed.emit()
