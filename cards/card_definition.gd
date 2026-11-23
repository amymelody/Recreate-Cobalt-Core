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
