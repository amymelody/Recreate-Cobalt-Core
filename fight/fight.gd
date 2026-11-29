class_name Fight
extends Node2D

@export var completion_scene: PackedScene = load("res://completion/completion.tscn")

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

var turn_draw: Draw

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player_ship = $PlayerShip
	player_ship.fight = self
	enemy_ship = $EnemyShip
	enemy_ship.fight = self
	energy_label = $EnergyLabel
	draw_pile = $DrawPile
	discard_pile = $DiscardPile
	hand = $Hand
	hand.fight = self
	hand.connect("card_hovered", _on_card_hovered)
	hand.connect("card_unhovered", _on_card_unhovered)
	hand.connect("remove_completed", _on_hand_remove_completed)
	hand.connect("clear_completed", _on_hand_clear_completed)
	
	turn_draw = Draw.new(player_ship, null, 5) # draw 5 cards every turn
	turn_draw.connect("completed", _on_turn_draw_completed)
	
	# init draw pile from deck
	draw_pile.init_from_deck(Player.deck, player_ship)
	
	# shuffle the draw pile.
	draw_pile.shuffle()
	
	# init player shield and evade
	player_ship.set_shield(min(init_shield, player_ship.max_shield))
	player_ship.set_status(Status.Type.EVADE, init_evade)
	
	#start first turn
	turn_count = 0
	start_turn()

func enable_input(enabled: bool):
	Player.fight_input_enabled = enabled

func set_player_turn_active(turn_active: bool):
	Player.player_turn_active = turn_active
	# force refresh of move indicators
	player_ship.set_status(Status.Type.EVADE, player_ship.get_evade())

func start_turn():
	turn_count += 1
	enable_input(false)
	set_player_turn_active(false)
	
	# reset energy and start next turn pattern for enemy ship
	set_energy(turn_energy)
	enemy_ship.start_turn(turn_count)

func set_energy(amount: int):
	energy = amount
	energy_label.text = str(energy)
	hand.update_energy_labels(energy)

func _on_enemy_ship_finished_start_turn() -> void:
	# draw 5 cards
	turn_draw.perform()

func _on_turn_draw_completed():
	enable_input(true)
	set_player_turn_active(true)

var active_card: Card

func _on_card_hovered(card: Card):
	active_card = card

func _on_card_unhovered(card: Card):
	if card == active_card:
		active_card = null
	
func _process(_delta) -> void:
	if Player.fight_input_enabled:
		if Input.is_action_just_pressed("end_turn"):
			end_turn()
		
		var evade = player_ship.get_evade()
		if evade > 0:
			if Input.is_action_just_pressed('move_left') && player_ship.move(-1):
				player_ship.set_status(Status.Type.EVADE, evade - 1)
				enable_input(false)
				player_ship.connect("move_completed", _on_move_from_input_completed)
			elif Input.is_action_just_pressed('move_right') && player_ship.move(1):
				player_ship.set_status(Status.Type.EVADE, evade - 1)
				enable_input(false)
				player_ship.connect("move_completed", _on_move_from_input_completed)
		
		if Input.is_action_just_pressed("select") && active_card != null && active_card.energy_cost <= energy:
			hand_remove_completed = false
			card_actions_completed = false
			active_card = hand.move_card_to(active_card, discard_pile)
			if active_card != null:
				set_energy(energy - active_card.energy_cost)
				enable_input(false)
				active_card.connect("actions_completed", _on_card_actions_completed)
				active_card.trigger_actions()

func _on_move_from_input_completed():
	player_ship.disconnect("move_completed", _on_move_from_input_completed)
	enable_input(true)

var hand_remove_completed: bool
func _on_hand_remove_completed():
	hand_remove_completed = true
	if card_actions_completed:
		enable_input(true)

var card_actions_completed: bool
func _on_card_actions_completed(card: Card):
	card.disconnect("actions_completed", _on_card_actions_completed)
	card_actions_completed = true
	if hand_remove_completed:
		enable_input(true)
	
	# if enemy hull reaches 0, end the fight (end the run for now since there's only one fight)
	if enemy_ship.is_dead():
		end_run(true)

func end_turn():
	enable_input(false)
	set_player_turn_active(false)
	
	# for each card in hand, move it to the discard pile
	hand.move_all_cards_to(discard_pile)

func _on_hand_clear_completed():
	enemy_ship.end_turn()

func _on_enemy_ship_finished_end_turn() -> void:
	# if player hull reaches 0, the run ends
	if player_ship.is_dead():
		end_run(false)
		return
	
	# clear player and enemy temp shield
	player_ship.set_temp_shield(0)
	enemy_ship.set_temp_shield(0)
	
	# go to next turn
	start_turn()

func end_run(victory: bool):
	Player.victory = victory
	Player.turn_count = turn_count
	get_tree().change_scene_to_packed(completion_scene)
