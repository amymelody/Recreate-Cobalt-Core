class_name StatusBuff
extends AmountAction

static var buff_intent_scene := load("res://visuals/intents/buff_intent.tscn")

var status: Status.Type

func _init(p_source_ship = null, p_source_part = null, p_status = Status.Type.EVADE, p_amount = 0):
	super(p_source_ship, p_source_part, p_amount)
	status = p_status
	
func _get_intent_visual_scene() -> PackedScene:
	return buff_intent_scene

func perform():
	if source_ship == null:
		printerr("Cannot perform StatusBuff without source ship")
	else:
		source_ship.set_status(status, source_ship._statuses.get(status, 0) + get_amount())
	completed.emit()
