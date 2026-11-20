class_name PlayerShip
extends Ship

func _ready() -> void:
	super()
	set_hull(max_hull)
	set_shield(0)

func _process(_delta: float) -> void:
	if Player.fight_input_enabled:
		var evade = _statuses.get(Status.Type.EVADE, 0)
		if evade > 0:
			if Input.is_action_just_pressed('move_left') && move_left():
				set_status(Status.Type.EVADE, evade - 1)
			elif Input.is_action_just_pressed('move_right') && move_right():
				set_status(Status.Type.EVADE, evade - 1)
