class_name Powerdrive
extends StatusBuff

func _init(p_source_ship = null, p_source_part = null, p_target_ship = null, p_amount = 0):
	super(p_source_ship, p_source_part, p_target_ship, Status.Type.POWERDRIVE, p_amount)
