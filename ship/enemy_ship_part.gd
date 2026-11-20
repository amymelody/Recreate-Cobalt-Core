class_name EnemyShipPart
extends ShipPart

enum IntentType {NONE, ATTACK, SHIELD, POWERDRIVE}

signal intent_set(intent_type: IntentType, amount: int)

static var enemy_cannon_scene: PackedScene = load("res://ship/visuals/enemy_ship_cannon.tscn")
static var enemy_missile_bay_scene: PackedScene = load("res://ship/visuals/enemy_ship_missile_bay.tscn")
static var enemy_part_scene: PackedScene = load("res://ship/visuals/enemy_ship_part.tscn")

static var damage_label_scene: PackedScene = load("res://visuals/count_label_damage.tscn")
static var damage_column_scene: PackedScene = load("res://visuals/damage_column.tscn")
static var shield_intent_scene := load("res://visuals/intents/shield_intent.tscn")
static var buff_intent_scene := load("res://visuals/intents/buff_intent.tscn")

var _intent_type := IntentType.NONE
var _intent_amount: int

var damage_label: Label
var damage_column: Node
var intent_visual: Node2D

func get_part_visual_scene() -> PackedScene:
	match part_type:
		PartType.CANNON:
			return enemy_cannon_scene
		PartType.MISSILE_BAY:
			return enemy_missile_bay_scene
	return enemy_part_scene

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
		IntentType.SHIELD:
			intent_visual = shield_intent_scene.instantiate()
		IntentType.POWERDRIVE:
			intent_visual = buff_intent_scene.instantiate()
	
	if intent_visual != null:
		add_child(intent_visual)
		intent_visual.position[1] = Constants.INTENT_Y_POS
	
	intent_set.emit(intent_type, amount)

func clear_intent():
	match _intent_type:
		IntentType.ATTACK:
			damage_label.queue_free()
			damage_column.queue_free()
	
	if intent_visual != null:
		intent_visual.queue_free()
		intent_visual = null
	
	_intent_type = IntentType.NONE
