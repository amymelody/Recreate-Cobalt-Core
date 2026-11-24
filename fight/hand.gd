class_name Hand
extends CardSequence

signal add_completed
signal remove_completed
signal clear_completed
signal card_hovered(card: Card)
signal card_unhovered(card: Card)

static var card_visual_scene: PackedScene = load("res://cards/card_visual.tscn")

var hbox_container: HBoxContainer
var card_draw_start: Node2D
var card_draw_end: Node2D
var card_discard_end: Node2D

var card_visuals: Dictionary[Card, CardVisual]

func _ready() -> void:
	hbox_container = $Control/HBoxContainer
	card_draw_start = $CardDrawStart
	card_draw_end = $CardDrawStart/CardDrawEnd
	card_discard_end = $CardDiscardEnd

var added_card: CardVisual

func add_card(card: Card):
	if added_card != null:
		printerr("Must wait for add card to complete before adding another card to Hand")
		return
	
	super(card)
	
	added_card = card_visual_scene.instantiate()
	card_draw_start.add_child(added_card)
	added_card.init_from_card(card)
	added_card.connect("hovered", _on_card_hovered)
	added_card.connect("unhovered", _on_card_unhovered)
	card_visuals[card] = added_card
	
	var scale_tween := create_tween()
	scale_tween.tween_property(added_card, "scale", Vector2.ONE, Constants.CARD_MOVE_DURATION).from(Vector2.ZERO)
	var move_tween := create_tween()
	move_tween.tween_property(added_card, "position", card_draw_end.position, Constants.CARD_MOVE_DURATION)
	move_tween.tween_callback(_on_add_tween_completed)

func _on_add_tween_completed():
	added_card.reparent(hbox_container, false)
	added_card = null
	add_completed.emit()

var removed_card: CardVisual

func move_card_to(card: Card, other_sequence: CardSequence) -> bool:
	if removed_card != null:
		printerr("Must wait for remove card to complete before removing another card from Hand")
		return false
		
	var card_count = cards.size()
	var removed = super(card, other_sequence)
	if !removed:
		return false
	
	remove_card_visual(card)
	return true

func move_last_card_to(other_sequence: CardSequence):
	if removed_card != null:
		printerr("Must wait for remove card to complete before removing another card from Hand")
		return
	
	var last = cards.size() - 1
	var card = cards[last]
	super(other_sequence)
	remove_card_visual(card)

func remove_card_visual(card: Card):
	removed_card = card_visuals[card]
	card_visuals.erase(card)
	removed_card.reparent(card_discard_end, true)
	var scale_tween := create_tween()
	scale_tween.tween_property(removed_card, "scale", Vector2.ZERO, Constants.CARD_MOVE_DURATION)
	var move_tween := create_tween()
	move_tween.tween_property(removed_card, "position", Vector2.ZERO, Constants.CARD_MOVE_DURATION)
	move_tween.tween_callback(_on_remove_tween_completed)

func _on_remove_tween_completed():
	removed_card.queue_free()
	removed_card = null
	remove_completed.emit()

func clear():
	super()

func _on_card_hovered(card_visual: CardVisual):
	card_hovered.emit(card_visual.card)

func _on_card_unhovered(card_visual: CardVisual):
	card_unhovered.emit(card_visual.card)
