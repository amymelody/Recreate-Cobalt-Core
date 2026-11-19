class_name Ship
extends Node2D

signal hull_changed(amount: int)
signal shield_changed(amount: int)
signal temp_shield_changed(amount: int)

@export var max_hull := 12
@export var max_shield := 4

var _hull: int
var _shield: int
var _temp_shield: int
var parts: Array[ShipPart]
var move_tween: Tween

func set_hull(amount: int):
	_hull = amount
	hull_changed.emit(amount)

func set_shield(amount: int):
	_shield = amount
	shield_changed.emit(amount)

func set_temp_shield(amount: int):
	_temp_shield = amount
	temp_shield_changed.emit(amount)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ShipUI.init_from_ship(self)
	set_temp_shield(0)
	parts.clear()
	for child in get_children():
		if child is ShipPart:
			parts.append(child)
			child.set_global_pos(child.local_pos)
			child.position = Vector2(child.local_pos * Constants.SHIP_PART_SPACING, 0)

func move_left():
	if move_tween != null && move_tween.is_running():
		return
	
	tween_to_position(position[0] - Constants.SHIP_PART_SPACING)
	for part in parts:
		part.set_global_pos(part._global_pos - 1)

func move_right():
	if move_tween != null && move_tween.is_running():
		return
	
	tween_to_position(position[0] + Constants.SHIP_PART_SPACING)
	for part in parts:
		part.set_global_pos(part._global_pos + 1)

func tween_to_position(pos_x: float):
	move_tween = create_tween()
	move_tween.set_ease(Constants.SHIP_MOVE_TWEEN_EASE)
	move_tween.set_trans(Constants.SHIP_MOVE_TWEEN_TRANS)
	move_tween.tween_property(self, 'position', Vector2(pos_x, position[1]), Constants.SHIP_MOVE_DURATION)
	move_tween.tween_callback(_on_move_tween_finished)

func _on_move_tween_finished():
	pass
