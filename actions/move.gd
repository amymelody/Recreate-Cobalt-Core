class_name Move
extends AmountAction

class Parser:
	extends AmountActionParser

	func create(split_string: PackedStringArray, source_ship: Ship) -> Action:
		return Move.new(source_ship, null, get_amount(split_string))

static var right_icon_texture: Texture2D = load("res://visuals/move_right.png")
static var left_icon_texture: Texture2D = load("res://visuals/move_left.png")
func get_icon() -> Texture2D:
	if get_amount() > 0:
		return right_icon_texture
	return left_icon_texture

#static var shield_intent_scene := load("res://visuals/intents/shield_intent.tscn")
	
#func _get_intent_visual_scene() -> PackedScene:
#	return shield_intent_scene

func perform():
	if source_ship == null:
		printerr("Cannot perform Move without source ship")
		completed.emit()
		return
	
	source_ship.connect("move_completed", _on_ship_move_completed)
	source_ship.move(get_amount())

func _on_ship_move_completed():
	source_ship.disconnect("move_completed", _on_ship_move_completed)
	completed.emit()
