extends Node2D

@export var init_shield := 1
@export var init_evade := 1
@export var turn_energy := 3
@export var draw_count := 5

var turn_count: int
var energy: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# empty the draw pile, discard pile, and hand
	
	# add each card in the deck to the draw pile. shuffle the draw pile.
	
	# init player shield and evade
	$PlayerShip.set_shield(min(init_shield, $PlayerShip.max_shield))
	$PlayerShip.set_status(Status.Type.EVADE, init_evade)
	
	#start first turn
	turn_count = 0
	start_turn()

func start_turn():
	turn_count += 1
	set_energy(turn_energy)
	$EnemyShip.start_turn(turn_count)

func set_energy(amount: int):
	energy = amount

func _on_enemy_ship_finished_start_turn() -> void:
	draw_cards(draw_count)
	enable_input(true)

func enable_input(enabled: bool):
	Player.fight_input_enabled = enabled
	# force refresh of move indicators
	$PlayerShip.set_status(Status.Type.EVADE, $PlayerShip._statuses.get(Status.Type.EVADE, 0))

func draw_cards(amount: int):
	pass
	
func _process(_delta) -> void:
	# check for end turn input
	if Input.is_action_just_pressed("end_turn"):
		end_turn()

func end_turn():
	enable_input(false)
	
	# for each card in hand, move it to the discard pile
	
	$EnemyShip.end_turn()

func _on_enemy_ship_finished_end_turn() -> void:
	# if player hull reaches 0, the run ends
	
	# clear player and enemy temp shield
	$PlayerShip.set_temp_shield(0)
	$EnemyShip.set_temp_shield(0)
	
	# go to next turn
	start_turn()
