class_name Draw
extends AmountAction

class Parser:
	extends AmountActionParser

	func create(split_string: PackedStringArray, source_ship: Ship) -> Action:
		return Draw.new(source_ship, null, get_amount(split_string))

static var icon_texture: Texture2D = load("res://visuals/draw.png")
func get_icon() -> Texture2D:
	return icon_texture

var draw_pile: CardPile
var discard_pile: CardPile
var hand: Hand
var draw_remaining: int

func _init(p_source_ship = null, p_source_part = null, p_amount = 0):
	super(p_source_ship, p_source_part, p_amount)
	if p_source_ship == null:
		return
	var fight = source_ship.fight
	draw_pile = fight.draw_pile
	discard_pile = fight.discard_pile
	hand = fight.hand
	hand.connect("add_completed", _on_hand_add_completed)

func perform():
	if source_ship == null:
		printerr("Cannot perform Draw without source ship")
		return
	
	draw_remaining = get_amount()
	
	# draw one card at a time
	draw_one()

func draw_one():
	if draw_remaining == 0:
		completed.emit()
		return
	
	# if draw pile is empty, shuffle discard pile into draw pile
	if draw_pile.is_empty():
		discard_pile.move_all_cards_to(draw_pile)
		draw_pile.shuffle()
	
	# end early if no cards remaining
	if draw_pile.is_empty():
		completed.emit()
		return
	
	draw_pile.move_last_card_to(hand)
	draw_remaining -= 1

func _on_hand_add_completed():
	draw_one()
