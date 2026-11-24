class_name Action
extends RefCounted

signal completed
	
var source_ship: Ship
var source_part: ShipPart

var intent_visual: Node

func _init(p_source_ship = null, p_source_part = null):
	source_ship = p_source_ship
	source_part = p_source_part
	intent_visual = null

func _get_intent_visual_scene() -> PackedScene:
	return null

func create_intent_visuals():
	if source_part == null:
		return
		
	var visual_scene = _get_intent_visual_scene()
	if visual_scene != null:
		intent_visual = visual_scene.instantiate()
		source_part.add_child(intent_visual)
		intent_visual.position[1] = Constants.INTENT_Y_POS

func destroy_intent_visuals():
	if intent_visual != null:
		intent_visual.queue_free()
		intent_visual = null

func add_to_actions_container(_container: Container):
	pass

func perform():
	completed.emit()
