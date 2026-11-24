class_name PlayerShip
extends Ship

func _ready() -> void:
	super()
	set_hull(max_hull)
	set_shield(0)
