class_name CardPile
extends CardSequence

var count_label: Label

func _ready() -> void:
	count_label = $Control/Label

func init_from_deck(deck: Deck, ship: Ship):
	clear()
	for card in deck.cards:
		add_card(Card.create_from_other(card, ship))

func add_card(card: Card):
	super(card)
	count_label.text = str(cards.size())

func move_card_to(card: Card, other_sequence: CardSequence) -> Card:
	var removed = super(card, other_sequence)
	count_label.text = str(cards.size())
	return removed

func move_last_card_to(other_sequence: CardSequence):
	super(other_sequence)
	count_label.text = str(cards.size())

func clear():
	super()
	count_label.text = "0"
