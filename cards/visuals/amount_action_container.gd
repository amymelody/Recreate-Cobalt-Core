class_name AmountActionContainer
extends HBoxContainer

var icon_rect: TextureRect
var amount_label: Label

func _ready() -> void:
	icon_rect = $Icon
	amount_label = $AmountLabel
