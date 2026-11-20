class_name EnemyShip
extends Ship

signal finished_start_turn
signal finished_end_turn

@export var initial_shield := 4

var move_rng := RandomNumberGenerator.new()
var cannon_pos: int
var target_pos: int
var turn_pattern: int

func _ready() -> void:
	super()
	set_hull(max_hull)
	set_shield(mini(initial_shield, max_shield))

func start_turn(turn: int):
	turn_pattern = turn % 2
	if turn_pattern == 1:
		move_to_player()
	else:
		set_intents()

func move_to_player():
	target_pos = attack_target_ship.parts[move_rng.randi_range(0, attack_target_ship.parts.size() - 1)]._global_pos
	cannon_pos = $Parts/Cannon._global_pos
	move_to_target()

func move_to_target():
	if cannon_pos > target_pos:
		move_left()
		cannon_pos -= 1
	elif cannon_pos < target_pos:
		move_right()
		cannon_pos += 1
	else:
		set_intents()

func _on_move_tween_finished():
	move_tween.stop()
	move_to_target()

func set_intents():
	# simple pattern alternating between attack and shield+buff
	if turn_pattern == 1:
		$Parts/Cannon.set_intent(EnemyShipPart.IntentType.ATTACK, 2 + get_powerdrive())
	else:
		$Parts/MissileBay.set_intent(EnemyShipPart.IntentType.SHIELD, 2)
		$Parts/Cockpit.set_intent(EnemyShipPart.IntentType.POWERDRIVE, 1)

	finished_start_turn.emit()

var next_intent_trigger_index := -1
var trigger_next_intent := false

func end_turn():
	# perform each intent from left to right
	next_intent_trigger_index = 0
	trigger_next_intent = true

func _process(_delta: float) -> void:
	if trigger_next_intent && next_intent_trigger_index >= 0:
		trigger_next_intent = false
		if next_intent_trigger_index >= parts.size():
			next_intent_trigger_index = -1
			finished_end_turn.emit()
		else:
			trigger_intent(parts[next_intent_trigger_index])

func trigger_intent(part: EnemyShipPart):
	match part._intent_type:
		EnemyShipPart.IntentType.SHIELD:
			set_shield(_shield + part._intent_amount)
		EnemyShipPart.IntentType.POWERDRIVE:
			set_status(Status.Type.POWERDRIVE, get_powerdrive() + part._intent_amount)
	
	match part._intent_type:
		EnemyShipPart.IntentType.ATTACK:
			start_attack(part, part._intent_amount)
		_:
			next_intent_trigger_index += 1
			trigger_next_intent = true
	
	part.clear_intent()

func _on_attack_completed(target_dead: bool):
	trigger_next_intent = true
	# if target died, force end of turn
	if target_dead:
		next_intent_trigger_index = parts.size()
	else:
		next_intent_trigger_index += 1
