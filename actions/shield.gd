class_name Shield
extends AmountAction

static var shield_intent_scene := load("res://visuals/intents/shield_intent.tscn")
	
func get_intent_visual_scene() -> PackedScene:
	return shield_intent_scene

func perform():
	source_ship.set_shield(source_ship._shield + amount)
	completed.emit()
