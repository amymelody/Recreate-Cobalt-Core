class_name CardDefinition
extends Resource

enum Pool {WHITE, BLUE, ORANGE, PURPLE}
enum Rarity {COMMON, UNCOMMON, RARE}

@export var name: StringName
@export var pool: Pool
@export var rarity: Rarity
@export var energy_cost: int
@export var attributes: PackedStringArray # exhaust, retain, flippable, etc
@export var actions: PackedStringArray
@export var upgrade_a_energy_cost: int
@export var upgrade_a_attributes: PackedStringArray
@export var upgrade_a_actions: PackedStringArray
@export var upgrade_b_energy_cost: int
@export var upgrade_b_attributes: PackedStringArray
@export var upgrade_b_actions: PackedStringArray

var action_parsers: Dictionary[String, ActionParser] = {
	"attack": Attack.Parser.new(),
	"evade": Evade.Parser.new(),
	"shield": Shield.Parser.new(),
	"powerdrive": Powerdrive.Parser.new(),
	"draw": Draw.Parser.new(),
	"temp_shield": TempShield.Parser.new(),
	"move": Move.Parser.new()
}

func validate() -> bool:
	if !validate_actions(actions):
		printerr("Invalid actions for card " + name)
		return false
	
	if !validate_actions(upgrade_a_actions):
		printerr("Invalid upgrade A actions for card " + name)
		return false
	
	if !validate_actions(upgrade_b_actions):
		printerr("Invalid upgrade B actions for card " + name)
		return false
	
	return true

func validate_actions(action_strings: PackedStringArray) -> bool:
	for action in action_strings:
		if action == null || action == "":
			printerr("Action string must not be empty")
			return false
			
		var action_substrings = action.split(" ")
		var action_name = action_substrings[0]
		if !action_parsers.has(action_name):
			printerr("No parser exists for action named " + action_name)
			return false
		
		var parser = action_parsers[action_name]
		if !parser.validate(action_substrings):
			printerr("Invalid action string '" + action + "'")
			return false
	
	return true

func create_basic_actions(source_ship: Ship) -> Array[Action]:
	return create_actions(actions, source_ship)

func create_upgrade_a_actions(source_ship: Ship) -> Array[Action]:
	return create_actions(upgrade_a_actions, source_ship)

func create_upgrade_b_actions(source_ship: Ship) -> Array[Action]:
	return create_actions(upgrade_b_actions, source_ship)

func create_actions(action_strings: PackedStringArray, source_ship: Ship) -> Array[Action]:
	var action_objects: Array[Action]
	for action in action_strings:
		var action_substrings = action.split(" ")
		var action_name = action_substrings[0]
		var parser = action_parsers[action_name]
		var action_obj = parser.create(action_substrings, source_ship)
		action_objects.append(action_obj)
	
	return action_objects
