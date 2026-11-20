class_name StatusContainer
extends PanelContainer

func set_icon(icon: Texture2D):
	$MarginContainer/HBoxContainer/TextureRect.texture = icon

func set_amount(amount: int):
	$MarginContainer/HBoxContainer/Label.text = str(amount)
