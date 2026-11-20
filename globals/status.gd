extends Node

enum Type {EVADE, POWERDRIVE}

static var evade_icon: Texture2D = load("res://visuals/evade.png")
static var powerdrive_icon: Texture2D = load("res://visuals/powerdrive.png")

static func get_icon(status: Type) -> Texture2D:
	match status:
		Status.Type.EVADE:
			return evade_icon
		Status.Type.POWERDRIVE:
			return powerdrive_icon
	return null
