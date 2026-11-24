class_name CardVisual
extends PanelContainer

var name_label: Label
var energy_label: Label

var card: Card

func _ready() -> void:
	name_label = $MarginContainer/VBoxContainer/NameLabel
	energy_label = $MarginContainer/VBoxContainer/PanelContainer/MarginContainer/EnergyLabel

func init_from_card(p_card: Card):
	card = p_card
	set_card_name(card.name)
	set_energy(card.energy_cost)

func set_card_name(card_name: StringName):
	name_label.text = card_name

func set_energy(energy: int):
	energy_label.text = str(energy)
