extends Node2D

@export var init_shield := 1
@export var init_evade := 1
@export var turn_energy := 3
@export var draw_count := 5

var player_ship: PlayerShip
var enemy_ship: EnemyShip
var energy_label: Label
var draw_pile: CardPile
var discard_pile: CardPile
var hand: Hand

var turn_count: int
var energy: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player_ship = $PlayerShip
	enemy_ship = $EnemyShip
	energy_label = $EnergyLabel
	draw_pile = $DrawPile
	discard_pile = $DiscardPile
	hand = $Hand
	
	# init draw pile from deck and empty discard pile and hand
	draw_pile.init_from_deck(Player.deck, player_ship)
	discard_pile.clear()
	hand.clear()
	
	# shuffle the draw pile.
	draw_pile.shuffle()
	
	# init player shield and evade
	player_ship.set_shield(min(init_shield, player_ship.max_shield))
	player_ship.set_status(Status.Type.EVADE, init_evade)
	
	#start first turn
	turn_count = 0
	start_turn()

func start_turn():
	turn_count += 1
	set_energy(turn_energy)
	enemy_ship.start_turn(turn_count)

func set_energy(amount: int):
	energy = amount

func _on_enemy_ship_finished_start_turn() -> void:
	draw_cards(draw_count)
	enable_input(true)

func enable_input(enabled: bool):
	Player.fight_input_enabled = enabled
	# force refresh of move indicators
	player_ship.set_status(Status.Type.EVADE, player_ship.get_evade())

func draw_cards(amount: int):
	pass
	
func _process(_delta) -> void:
	# check for end turn input
	if Input.is_action_just_pressed("end_turn"):
		end_turn()

func end_turn():
	enable_input(false)
	
	# for each card in hand, move it to the discard pile
	
	enemy_ship.end_turn()

func _on_enemy_ship_finished_end_turn() -> void:
	# if player hull reaches 0, the run ends
	
	# clear player and enemy temp shield
	player_ship.set_temp_shield(0)
	enemy_ship.set_temp_shield(0)
	
	# go to next turn
	start_turn()
