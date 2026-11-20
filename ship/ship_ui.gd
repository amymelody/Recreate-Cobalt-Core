extends Node2D

static var hull_rect_scene: PackedScene = load("res://ship/visuals/hull_rect.tscn")
static var shield_rect_scene: PackedScene = load("res://ship/visuals/shield_rect.tscn")
static var status_container_scene: PackedScene = load("res://ship/visuals/status_container.tscn")

var ship: Ship
var is_player: bool

var hull_container: Node
var shield_container: Node
var hull_rects: Array[ColorRect]
var shield_rects: Array[ColorRect]
var temp_shield_rects: Array[ColorRect]
var hull := 0
var shield := 0
var temp_shield := 0

func init_from_ship(in_ship: Ship):
	ship = in_ship
	is_player = is_instance_of(ship, PlayerShip)
	_on_hull_changed(ship._hull)
	ship.connect('hull_changed', _on_hull_changed)
	_on_shield_changed(ship._shield)
	ship.connect('shield_changed', _on_shield_changed)
	_on_temp_shield_changed(ship._temp_shield)
	ship.connect('temp_shield_changed', _on_temp_shield_changed)
	ship.connect('status_changed', _on_status_changed)
	if is_player:
		$Health.position[1] = Constants.PLAYER_SHIP_HEALTH_Y_POS
		$Statuses.position[1] = Constants.PLAYER_SHIP_STATUS_Y_POS
	else:
		$Health.position[1] = Constants.ENEMY_SHIP_HEALTH_Y_POS
		$Statuses.position[1] = Constants.ENEMY_SHIP_STATUS_Y_POS
	
	$MoveIndicators.visible = false
	hull_container = $Health/HBoxContainer/HullPanelContainer/MarginContainer/HBoxContainer
	shield_container = $Health/HBoxContainer/ShieldPanelContainer/MarginContainer/HBoxContainer
	for i in ship.max_hull:
		var hull_rect: ColorRect = hull_rect_scene.instantiate()
		hull_container.add_child(hull_rect)
		hull_rects.append(hull_rect)
		hull_rect.color = Constants.HULL_MISSING_COLOR
	
	for i in ship.max_shield:
		var shield_rect: ColorRect = shield_rect_scene.instantiate()
		shield_container.add_child(shield_rect)
		shield_rects.append(shield_rect)
		shield_rect.color = Constants.SHIELD_MISSING_COLOR

func _on_hull_changed(amount: int):
	# gained hull
	for i in range(hull, amount):
		hull_rects[i].color = Constants.HULL_COLOR
	
	# lost hull
	for i in range(amount, hull):
		hull_rects[i].color = Constants.HULL_MISSING_COLOR
	
	hull = amount

func _on_shield_changed(amount: int):
	# gained shield
	for i in range(shield, amount):
		shield_rects[i].color = Constants.SHIELD_COLOR
	
	# lost shield
	for i in range(amount, shield):
		shield_rects[i].color = Constants.SHIELD_MISSING_COLOR
	
	shield = amount

func _on_temp_shield_changed(amount: int):
	# gained temp shield
	for i in range(temp_shield, amount):
		var temp_shield_rect: ColorRect = shield_rect_scene.instantiate()
		shield_container.add_child(temp_shield_rect)
		temp_shield_rects.append(temp_shield_rect)
		temp_shield_rect.color = Constants.TEMP_SHIELD_COLOR
	
	# lost temp shield
	var end := temp_shield_rects.size() - 1
	for i in range(temp_shield - amount):
		var temp_shield_rect = temp_shield_rects[end]
		temp_shield_rect.queue_free()
		temp_shield_rects.remove_at(end)
		end -= 1
	
	temp_shield = amount

var status_containers: Dictionary[Status.Type, StatusContainer]

func _on_status_changed(status: Status.Type, amount: int):
	var status_container: StatusContainer = status_containers.get(status)
	if amount > 0:
		if status_container == null:
			status_container = status_container_scene.instantiate()
			$Statuses/HBoxContainer.add_child(status_container)
			status_containers[status] = status_container
			status_container.set_icon(Status.get_icon(status))
		status_container.set_amount(amount)
	elif status_container != null:
		status_container.queue_free()
		status_containers.erase(status)
	
	if status == Status.Type.EVADE:
		$MoveIndicators.visible = is_player && (amount > 0) && Player.fight_input_enabled
