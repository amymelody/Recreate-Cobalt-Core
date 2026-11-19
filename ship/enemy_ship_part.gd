class_name EnemyShipPart
extends ShipPart

enum IntentType {ATTACK, SHIELD}

signal intent_set(intent_type: IntentType, amount: int)
signal intent_triggered

static var enemy_cannon_scene: PackedScene = load("res://ship/visuals/enemy_ship_cannon.tscn")
static var enemy_missile_bay_scene: PackedScene = load("res://ship/visuals/enemy_ship_missile_bay.tscn")
static var enemy_part_scene: PackedScene = load("res://ship/visuals/enemy_ship_part.tscn")

static var damage_label_scene: PackedScene = load("res://visuals/count_label_damage.tscn")
static var damage_column_scene: PackedScene = load("res://visuals/damage_column.tscn")

var _intent_type: IntentType
var _intent_amount: int

var damage_label: Label
var damage_column: Node

func instantiate_part_visual():
	var part_visual: Node
	match part_type:
		PartType.CANNON:
			part_visual = enemy_cannon_scene.instantiate()
		PartType.MISSILE_BAY:
			part_visual = enemy_missile_bay_scene.instantiate()
		_:
			part_visual = enemy_part_scene.instantiate()
	add_child(part_visual)

func set_intent(intent_type: IntentType, amount: int):
	_intent_type = intent_type
	_intent_amount = amount
	match intent_type:
		IntentType.ATTACK:
			damage_label = damage_label_scene.instantiate()
			add_child(damage_label)
			damage_label.text = str(amount)
			damage_label.offset_transform_enabled = true
			damage_label.offset_transform_position[1] = 60
			damage_column = damage_column_scene.instantiate()
			add_child(damage_column)
	
	intent_set.emit(intent_type, amount)

func trigger_intent():
	match _intent_type:
		IntentType.ATTACK:
			damage_label.queue_free()
			damage_column.queue_free()
	
	intent_triggered.emit()
