class_name PlayerShip
extends Ship

func _ready() -> void:
	super()
	set_hull(max_hull)
	set_shield(0)

func move(amount: int) -> bool:
	# move enemy ship instead of player, so UI can remain separate from player ship
	target_ship.connect("move_completed", _on_enemy_move_completed)
	return target_ship.move(-amount)

func _on_enemy_move_completed():
	target_ship.disconnect("move_completed", _on_enemy_move_completed)
	move_completed.emit()
