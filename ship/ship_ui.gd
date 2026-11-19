extends Node2D

static var status_container_scene: PackedScene = load("res://ship/visuals/status_container.tscn")
static var evade_icon: Texture2D = load("res://visuals/evade.png")

var ship: Ship
var is_player: bool

var evade_status_container: Node = null

func init_from_ship(in_ship: Ship):
	ship = in_ship
	is_player = is_instance_of(ship, PlayerShip)
	_on_hull_changed(ship._hull)
	ship.connect('hull_changed', _on_hull_changed)
	_on_shield_changed(ship._shield)
	ship.connect('shield_changed', _on_shield_changed)
	_on_temp_shield_changed(ship._temp_shield)
	ship.connect('temp_shield_changed', _on_temp_shield_changed)
	if is_player:
		_on_evade_changed(ship._evade)
		ship.connect('evade_changed', _on_evade_changed)
	else:
		$MoveIndicators.visible = false

func _on_hull_changed(amount: int):
	pass

func _on_shield_changed(amount: int):
	pass

func _on_temp_shield_changed(amount: int):
	pass

func _on_evade_changed(amount: int):
	$MoveIndicators.visible = is_player && (amount > 0) && Player.fight_input_enabled
	if amount > 0:
		if evade_status_container == null:
			evade_status_container = status_container_scene.instantiate()
			$Statuses/HBoxContainer.add_child(evade_status_container)
			evade_status_container.set_icon(evade_icon)
		evade_status_container.set_amount(amount)
	elif evade_status_container != null:
		evade_status_container.queue_free()
		evade_status_container = null
