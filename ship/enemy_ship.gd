class_name EnemyShip
extends Ship

signal finished_start_turn
signal finished_end_turn

@export var initial_shield := 4

var cannon: EnemyShipPart
var missile_bay: EnemyShipPart
var cockpit: EnemyShipPart

var move_rng := RandomNumberGenerator.new()
var cannon_pos: int
var target_pos: int
var turn_pattern: int

func _ready() -> void:
	super()
	set_hull(max_hull)
	set_shield(mini(initial_shield, max_shield))
	cannon = $Parts/Cannon
	missile_bay = $Parts/MissileBay
	cockpit = $Parts/Cockpit

func start_turn(turn: int):
	turn_pattern = turn % 2
	if turn_pattern == 1:
		move_to_player()
	else:
		set_intents()

func move_to_player():
	target_pos = attack_target_ship.parts[move_rng.randi_range(0, attack_target_ship.parts.size() - 1)]._global_pos
	cannon_pos = cannon._global_pos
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

var intents: Array[Action]

func set_intents():
	# simple pattern alternating between attack and shield+buff
	if turn_pattern == 1:
		var attack = Attack.new(self, cannon, attack_target_ship, 2 + get_powerdrive())
		attack.create_intent_visuals()
		intents.append(attack)
	else:
		var powerdrive = Powerdrive.new(self, cockpit, null, 1)
		powerdrive.create_intent_visuals()
		intents.append(powerdrive)
		var shield = Shield.new(self, missile_bay, null, 2)
		shield.create_intent_visuals()
		intents.append(shield)

	finished_start_turn.emit()

var intent_trigger_index := -1
var trigger_next_intent := false

func end_turn():
	# perform each intent from left to right
	intent_trigger_index = 0
	trigger_intent()

func trigger_intent():
	if intent_trigger_index >= intents.size():
		finish_end_turn()
		return
	
	var intent = intents[intent_trigger_index]
	intent.connect("completed", _on_intent_completed)
	intent.perform()

func _on_intent_completed():
	var intent = intents[intent_trigger_index]
	intent.destroy_intent_visuals()
	# if target died, force end of turn
	if attack_target_ship.is_dead():
		intent_trigger_index = parts.size()
	else:
		intent_trigger_index += 1
	trigger_intent()

func finish_end_turn():
	intents.clear()
	finished_end_turn.emit()
