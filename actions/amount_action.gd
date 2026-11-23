class_name AmountAction
extends Action

var amount: int

func _init(p_source_ship = null, p_source_part = null, p_target_ship = null, p_amount = 0):
	super(p_source_ship, p_source_part, p_target_ship)
	amount = p_amount

static func validate_split_string(split_string: PackedStringArray) -> bool:
	if split_string.size() < 2:
		printerr("AmountAction string needs at least 2 substrings separated by whitespace")
		return false
	
	if !split_string[1].is_valid_int():
		printerr("AmountAction string must have a valid int for its second substring")
		return false
	
	return true
