class_name Ship
extends Node2D

signal hull_changed(amount: int)
signal shield_changed(amount: int)
signal temp_shield_changed(amount: int)
signal status_changed(status: Status.Type, amount: int)

@export var max_hull := 12
@export var max_shield := 4

var _hull: int
var _shield: int
var _temp_shield: int
var _statuses: Dictionary[Status.Type, int]

func set_hull(amount: int):
	_hull = mini(amount, max_hull)
	hull_changed.emit(_hull)

func set_shield(amount: int):
	_shield = mini(amount, max_shield)
	shield_changed.emit(_shield)

func set_temp_shield(amount: int):
	_temp_shield = amount
	temp_shield_changed.emit(_temp_shield)

func set_status(status: Status.Type, amount: int):
	_statuses[status] = amount
	status_changed.emit(status, amount)

func is_dead() -> bool:
	return _hull <= 0

func get_evade() -> int:
	return _statuses.get(Status.Type.EVADE, 0)

func get_powerdrive() -> int:
	return _statuses.get(Status.Type.POWERDRIVE, 0)

var parts: Array[ShipPart]
var attack_target_ship: Ship
var animation_player: AnimationPlayer

func sort_parts(a: ShipPart, b: ShipPart) -> bool:
	if a._global_pos < b._global_pos:
		return true
	return false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ShipUI.init_from_ship(self)
	var player_ship: Ship = get_tree().get_first_node_in_group('player')
	var enemy_ship: Ship = get_tree().get_first_node_in_group('enemy')
	if player_ship == self:
		attack_target_ship = enemy_ship
	else:
		attack_target_ship = player_ship

	attack_target_ship.connect("take_damage_finished", _on_target_take_damage_finished)
	animation_player = $AnimationPlayer
	animation_player.connect("animation_finished", _on_animation_finished)
	set_temp_shield(0)
	parts.clear()
	for child in $Parts.get_children():
		if child is ShipPart:
			parts.append(child)
			child.set_global_pos(child.local_pos)
			child.position = Vector2(child.local_pos * Constants.SHIP_PART_SPACING, 0)
			child.connect("attack_anim_finished", _on_attack_anim_finished)
	
	parts.sort_custom(sort_parts)

var move_tween: Tween

func move_left() -> bool:
	if move_tween != null && move_tween.is_running():
		return false
	
	tween_to_position(position[0] - Constants.SHIP_PART_SPACING)
	for part in parts:
		part.set_global_pos(part._global_pos - 1)
	return true

func move_right() -> bool:
	if move_tween != null && move_tween.is_running():
		return false
	
	tween_to_position(position[0] + Constants.SHIP_PART_SPACING)
	for part in parts:
		part.set_global_pos(part._global_pos + 1)
	return true

func tween_to_position(pos_x: float):
	move_tween = create_tween()
	move_tween.set_ease(Constants.SHIP_MOVE_TWEEN_EASE)
	move_tween.set_trans(Constants.SHIP_MOVE_TWEEN_TRANS)
	move_tween.tween_property(self, 'position', Vector2(pos_x, position[1]), Constants.SHIP_MOVE_DURATION)
	move_tween.tween_callback(_on_move_tween_finished)

func _on_move_tween_finished():
	pass

var attacking_source_part: ShipPart
var attacking_damage: int

func start_attack(source_part: ShipPart, damage: int):
	if attacking_source_part != null:
		return
	
	attacking_source_part = source_part
	attacking_damage = damage
	if source_part.animation_player != null:
		source_part.animation_player.play(Constants.CANNON_FIRE_ANIM_NAME)
	else:
		complete_attack()

func _on_attack_anim_finished():
	complete_attack()

func complete_attack():
	if attacking_source_part != null:
		attack_target_ship.take_damage(attacking_source_part._global_pos, attacking_damage)

func _on_target_take_damage_finished(dead: bool):
	attacking_source_part = null
	_on_attack_completed(dead)

func _on_attack_completed(target_dead: bool):
	pass

signal take_damage_finished(dead: bool)

func take_damage(hit_pos: int, damage: int):
	# check which part was hit, if any
	var hit_part: ShipPart = null
	for part in parts:
		if part._global_pos == hit_pos:
			hit_part = part
			break
	
	# first hit temp shield, then shield, then hull
	if hit_part != null:
		var temp_dmg_taken = mini(_temp_shield, damage)
		set_temp_shield(_temp_shield - temp_dmg_taken)
		damage -= temp_dmg_taken
		var shield_dmg_taken = mini(_shield, damage)
		set_shield(_shield - shield_dmg_taken)
		damage -= shield_dmg_taken
		var hull_dmg_taken = mini(_hull, damage)
		set_hull(_hull - hull_dmg_taken)
		animation_player.play(Constants.SHIP_HIT_ANIM_NAME)
	else:
		take_damage_finished.emit(false)

func _on_animation_finished(anim_name: StringName):
	if anim_name == Constants.SHIP_HIT_ANIM_NAME:
		take_damage_finished.emit(is_dead())
