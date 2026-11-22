class_name AmountAction
extends Action

var amount: int

func _init(p_source_ship = null, p_source_part = null, p_target_ship = null, p_amount = 0):
	super(p_source_ship, p_source_part, p_target_ship)
	amount = p_amount
