class_name PlayerShip
extends Ship

signal evade_changed(amount: int)

var _evade: int

func set_evade(amount: int):
	_evade = amount
	evade_changed.emit(amount)

func _ready() -> void:
	super()
	set_hull(max_hull)
	set_shield(0)
	set_evade(0)

func _process(_delta: float) -> void:
	if Player.fight_input_enabled:
		if _evade > 0:
			if Input.is_action_just_pressed('move_left'):
				move_left()
				set_evade(_evade - 1)
			elif Input.is_action_just_pressed('move_right'):
				move_right()
				set_evade(_evade - 1)
