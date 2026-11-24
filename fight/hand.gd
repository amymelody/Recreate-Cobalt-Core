class_name Hand
extends CardSequence

signal add_completed
signal remove_completed
signal clear_completed

static var card_visual_scene: PackedScene = load("res://cards/card_visual.tscn")

var hbox_container: HBoxContainer
var card_draw_start: Node2D
var card_draw_end: Node2D
var card_discard_end: Node2D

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
	var scale_tween := create_tween()
	scale_tween.tween_property(added_card, "scale", Vector2.ONE, Constants.CARD_MOVE_DURATION).from(Vector2.ZERO)
	var move_tween := create_tween()
	move_tween.tween_property(added_card, "position", card_draw_end.position, Constants.CARD_MOVE_DURATION)
	move_tween.tween_callback(_on_add_tween_completed)

func _on_add_tween_completed():
	added_card.reparent(hbox_container, false)
	added_card = null
	add_completed.emit()

func clear():
	super()

func move_last_card_to(other_sequence: CardSequence):
	super(other_sequence)
