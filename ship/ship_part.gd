class_name ShipPart
extends Node2D

enum PartType {BASIC, CANNON, MISSILE_BAY}

signal global_pos_changed(pos: int)
signal attack_anim_finished

static var player_cannon_scene: PackedScene = load("res://ship/visuals/player_ship_cannon.tscn")
static var player_missile_bay_scene: PackedScene = load("res://ship/visuals/player_ship_missile_bay.tscn")
static var player_part_scene: PackedScene = load("res://ship/visuals/player_ship_part.tscn")
static var pos_label_scene: PackedScene = load("res://ship/visuals/pos_label.tscn")

@export var part_type: PartType
@export var local_pos: int
@export var debug_pos_label: bool

var _global_pos: int
var pos_label: Label
var part_visual: Node
var animation_player: AnimationPlayer

func set_global_pos(pos: int):
	_global_pos = pos
	global_pos_changed.emit(pos)
	if debug_pos_label:
		pos_label.text = str(pos)
	else:
		pos_label.text = ""

func _ready() -> void:
	instantiate_part_visual()
	pos_label = pos_label_scene.instantiate()
	add_child(pos_label)
	pos_label.position[1] = -45

func instantiate_part_visual():
	part_visual = get_part_visual_scene().instantiate()
	add_child(part_visual)
	if part_visual.has_node("AnimationPlayer"):
		animation_player = part_visual.get_node("AnimationPlayer")
		animation_player.connect("animation_finished", _on_animation_finished)
	else:
		animation_player = null

func get_part_visual_scene() -> PackedScene:
	match part_type:
		PartType.CANNON:
			return player_cannon_scene
		PartType.MISSILE_BAY:
			return player_missile_bay_scene
	return player_part_scene

func _on_animation_finished(anim_name: StringName):
	if anim_name == Constants.CANNON_FIRE_ANIM_NAME:
		attack_anim_finished.emit()
