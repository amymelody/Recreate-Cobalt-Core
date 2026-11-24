class_name CardVisual
extends PanelContainer

static var stylebox_white: StyleBox = load("res://cards/visuals/card_stylebox_white.tres")
static var stylebox_blue: StyleBox = load("res://cards/visuals/card_stylebox_blue.tres")
static var stylebox_orange: StyleBox = load("res://cards/visuals/card_stylebox_orange.tres")
static var stylebox_purple: StyleBox = load("res://cards/visuals/card_stylebox_purple.tres")

signal hovered(card_visual: CardVisual)
signal unhovered(card_visual: CardVisual)

var name_label: Label
var energy_label: Label
var actions_container: Container

var card: Card

func _ready() -> void:
	name_label = $MarginContainer/VBoxContainer/NameLabel
	energy_label = $MarginContainer/VBoxContainer/PanelContainer/MarginContainer/EnergyLabel
	actions_container = $MarginContainer/VBoxContainer/PanelContainer/MarginContainer/Actions
	offset_transform_enabled = true
	connect("mouse_entered", _on_mouse_entered)
	connect("mouse_exited", _on_mouse_exited)

func init_from_card(p_card: Card):
	card = p_card
	set_card_name(card.name)
	set_energy(card.energy_cost)
	for action in card.actions:
		action.add_to_actions_container(actions_container)
	
	var stylebox := stylebox_white
	match card.definition.pool:
		CardDefinition.Pool.WHITE:
			stylebox = stylebox_white
		CardDefinition.Pool.BLUE:
			stylebox = stylebox_blue
		CardDefinition.Pool.ORANGE:
			stylebox = stylebox_orange
		CardDefinition.Pool.PURPLE:
			stylebox = stylebox_purple
	remove_theme_stylebox_override("panel")
	add_theme_stylebox_override("panel", stylebox)

func set_card_name(card_name: StringName):
	name_label.text = card_name

func set_energy(energy: int):
	energy_label.text = str(energy)

var move_tween: Tween

func _on_mouse_entered():
	hovered.emit(self)
	if move_tween != null:
		move_tween.stop()
	move_tween = create_tween()
	move_tween.tween_property(self, "offset_transform_position", Vector2(0, Constants.CARD_HOVER_Y_OFFSET), Constants.CARD_MOVE_DURATION)

func _on_mouse_exited():
	unhovered.emit(self)
	if move_tween != null:
		move_tween.stop()
	move_tween = create_tween()
	move_tween.tween_property(self, "offset_transform_position", Vector2.ZERO, Constants.CARD_MOVE_DURATION)
