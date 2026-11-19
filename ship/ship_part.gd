class_name ShipPart
extends Node2D

enum PartType {BASIC, CANNON, MISSILE_BAY}

signal global_pos_changed(pos: int)

static var player_cannon_scene: PackedScene = load("res://ship/visuals/player_ship_cannon.tscn")
static var player_missile_bay_scene: PackedScene = load("res://ship/visuals/player_ship_missile_bay.tscn")
static var player_part_scene: PackedScene = load("res://ship/visuals/player_ship_part.tscn")
static var pos_label_scene: PackedScene = load("res://ship/visuals/pos_label.tscn")

@export var part_type: PartType
@export var local_pos: int

var _global_pos: int
var pos_label: Label

func set_global_pos(pos: int):
	_global_pos = pos
	global_pos_changed.emit(pos)
	pos_label.text = str(pos)

func _ready() -> void:
	instantiate_part_visual()
	pos_label = pos_label_scene.instantiate()
	add_child(pos_label)
	pos_label.position[1] = -45

func instantiate_part_visual():
	var part_visual: Node
	match part_type:
		PartType.CANNON:
			part_visual = player_cannon_scene.instantiate()
		PartType.MISSILE_BAY:
			part_visual = player_missile_bay_scene.instantiate()
		_:
			part_visual = player_part_scene.instantiate()
	add_child(part_visual)
