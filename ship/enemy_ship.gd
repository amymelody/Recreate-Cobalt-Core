class_name EnemyShip
extends Ship

signal finished_start_turn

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
	var player_ship: PlayerShip = get_tree().get_first_node_in_group('player')
	target_pos = player_ship.parts[move_rng.randi_range(0, player_ship.parts.size() - 1)]._global_pos
	cannon_pos = $Cannon._global_pos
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
	# simple pattern alternating between attack and shield
	if turn_pattern == 1:
		$Cannon.set_intent(EnemyShipPart.IntentType.ATTACK, 2)
	else:
		$MissileBay.set_intent(EnemyShipPart.IntentType.SHIELD, 2)

	finished_start_turn.emit()
