class_name Powerdrive
extends StatusBuff

class Parser:
	extends AmountActionParser

	func create(split_string: PackedStringArray, source_ship: Ship, source_part: ShipPart) -> Action:
		return Powerdrive.new(source_ship, source_part, get_amount(split_string))

func _init(p_source_ship = null, p_source_part = null, p_amount = 0):
	super(p_source_ship, p_source_part, Status.Type.POWERDRIVE, p_amount)
