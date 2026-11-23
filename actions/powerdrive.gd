class_name Powerdrive
extends StatusBuff

class Parser:
	extends ActionParser
	
	func validate(split_string: PackedStringArray) -> bool:
		return AmountAction.validate_split_string(split_string)

	func create(split_string: PackedStringArray) -> Action:
		return null

func _init(p_source_ship = null, p_source_part = null, p_target_ship = null, p_amount = 0):
	super(p_source_ship, p_source_part, p_target_ship, Status.Type.POWERDRIVE, p_amount)
