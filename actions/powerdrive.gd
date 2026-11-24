class_name Powerdrive
extends StatusBuff

class Parser:
	extends AmountActionParser

	func create(split_string: PackedStringArray, source_ship: Ship) -> Action:
		return Powerdrive.new(source_ship, null, get_amount(split_string))

static var icon_texture: Texture2D = load("res://visuals/powerdrive.png")
func get_icon() -> Texture2D:
	return icon_texture

func _init(p_source_ship = null, p_source_part = null, p_amount = 0):
	super(p_source_ship, p_source_part, Status.Type.POWERDRIVE, p_amount)
