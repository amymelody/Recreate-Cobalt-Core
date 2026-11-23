class_name AmountAction
extends Action

class AmountActionParser:
	extends ActionParser
	
	func validate(split_string: PackedStringArray) -> bool:
		if split_string.size() < 2:
			printerr("AmountAction string needs at least 2 substrings separated by whitespace")
			return false
		
		if !split_string[1].is_valid_int():
			printerr("AmountAction string must have a valid int for its second substring")
			return false
		
		return true

	func get_amount(split_string: PackedStringArray) -> int:
		return split_string[1].to_int()

var amount: int

func _init(p_source_ship = null, p_source_part = null, p_amount = 0):
	super(p_source_ship, p_source_part)
	amount = p_amount
