class_name Attack
extends AmountAction

class Parser:
	extends ActionParser
	
	func validate(split_string: PackedStringArray) -> bool:
		return AmountAction.validate_split_string(split_string)

	func create(split_string: PackedStringArray) -> Action:
		return null

static var damage_label_scene: PackedScene = load("res://visuals/count_label_damage.tscn")
static var damage_column_scene: PackedScene = load("res://visuals/damage_column.tscn")

var damage_label: Label
var damage_column: Node

func get_damage() -> int:
	return amount + source_ship.get_powerdrive()

func create_intent_visuals():
	super()
	damage_label = damage_label_scene.instantiate()
	source_part.add_child(damage_label)
	damage_label.text = str(get_damage())
	damage_label.offset_transform_enabled = true
	damage_label.offset_transform_position[1] = 60
	damage_column = damage_column_scene.instantiate()
	source_part.add_child(damage_column)

func destroy_intent_visuals():
	super()
	damage_label.queue_free()
	damage_label = null
	damage_column.queue_free()
	damage_column = null

func perform():
	source_part.connect("attack_anim_finished", _on_attack_anim_finished)
	target_ship.connect("take_damage_finished", _on_target_take_damage_finished)
	if source_part.animation_player != null:
		source_part.animation_player.play(Constants.CANNON_FIRE_ANIM_NAME)
	else:
		complete_attack()

func _on_attack_anim_finished():
	complete_attack()

func complete_attack():
	target_ship.take_damage(source_part._global_pos, get_damage())

func _on_target_take_damage_finished():
	source_part.disconnect("attack_anim_finished", _on_attack_anim_finished)
	target_ship.disconnect("take_damage_finished", _on_target_take_damage_finished)
	completed.emit()
