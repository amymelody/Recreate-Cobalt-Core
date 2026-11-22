class_name EnemyShipPart
extends ShipPart

static var enemy_cannon_scene: PackedScene = load("res://ship/visuals/enemy_ship_cannon.tscn")
static var enemy_missile_bay_scene: PackedScene = load("res://ship/visuals/enemy_ship_missile_bay.tscn")
static var enemy_part_scene: PackedScene = load("res://ship/visuals/enemy_ship_part.tscn")

func get_part_visual_scene() -> PackedScene:
	match part_type:
		PartType.CANNON:
			return enemy_cannon_scene
		PartType.MISSILE_BAY:
			return enemy_missile_bay_scene
	return enemy_part_scene
