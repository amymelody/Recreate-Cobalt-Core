class_name Action
extends RefCounted

signal completed
	
var source_ship: Ship
var source_part: ShipPart
var target_ship: Ship

var intent_visual: Node

func _init(p_source_ship = null, p_source_part = null, p_target_ship = null):
	source_ship = p_source_ship
	source_part = p_source_part
	target_ship = p_target_ship
	intent_visual = null

func get_intent_visual_scene() -> PackedScene:
	return null

func create_intent_visuals():
	var visual_scene = get_intent_visual_scene()
	if visual_scene != null:
		intent_visual = visual_scene.instantiate()
		source_part.add_child(intent_visual)
		intent_visual.position[1] = Constants.INTENT_Y_POS

func destroy_intent_visuals():
	if intent_visual != null:
		intent_visual.queue_free()
		intent_visual = null

func perform():
	completed.emit()
