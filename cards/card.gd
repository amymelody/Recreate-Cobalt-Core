class_name Card
extends RefCounted

enum UpgradeType {BASIC, UPGRADE_A, UPGRADE_B}

signal actions_completed(card: Card)

var definition: CardDefinition
var name: StringName
var upgrade_type: UpgradeType
var energy_cost: int
var actions: Array[Action]

func _init(p_definition: CardDefinition = null, p_upgrade_type = UpgradeType.BASIC, source_ship: Ship = null) -> void:
	definition = p_definition
	name = definition.name
	upgrade_type = p_upgrade_type
	match p_upgrade_type:
		UpgradeType.BASIC:
			energy_cost = p_definition.energy_cost
		UpgradeType.UPGRADE_A:
			energy_cost = p_definition.upgrade_a_energy_cost
			name += " A"
		UpgradeType.UPGRADE_B:
			energy_cost = p_definition.upgrade_b_energy_cost
			name += " B"
	_create_actions(source_ship)

static func create_from_other(other: Card, source_ship: Ship) -> Card:
	return Card.new(other.definition, other.upgrade_type, source_ship)

func _create_actions(source_ship: Ship):
	match upgrade_type:
		UpgradeType.BASIC:
			actions = definition.create_basic_actions(source_ship)
		UpgradeType.UPGRADE_A:
			actions = definition.create_upgrade_a_actions(source_ship)
		UpgradeType.UPGRADE_B:
			actions = definition.create_upgrade_b_actions(source_ship)

var next_action_index: int

func trigger_actions():
	next_action_index = 0
	_trigger_next_action()

func _trigger_next_action():
	if next_action_index >= actions.size():
		actions_completed.emit(self)
		return
	
	var action = actions[next_action_index]
	action.connect("completed", _on_action_completed)
	action.perform()

func _on_action_completed():
	var action = actions[next_action_index]
	action.disconnect("completed", _on_action_completed)
	# if target died, force end of actions
	if action.source_ship != null && action.source_ship.target_ship.is_dead():
		next_action_index = actions.size()
	else:
		next_action_index += 1
	_trigger_next_action()
