class_name Attack
extends AmountAction

class Parser:
	extends AmountActionParser

	func create(split_string: PackedStringArray, source_ship: Ship) -> Action:
		var cannon = null if source_ship == null else source_ship.get_node("Parts/Cannon")
		return Attack.new(source_ship, cannon, get_amount(split_string))

static var icon_texture: Texture2D = load("res://visuals/attack.png")
func get_icon() -> Texture2D:
	return icon_texture

static var damage_label_scene: PackedScene = load("res://visuals/count_label_damage.tscn")
static var damage_column_scene: PackedScene = load("res://visuals/damage_column.tscn")

var damage_label: Label
var damage_column: Node

func get_amount() -> int:
	return amount if source_ship == null else amount + source_ship.get_powerdrive()

func create_intent_visuals():
	super()
	
	if source_part == null:
		return
		
	damage_label = damage_label_scene.instantiate()
	source_part.add_child(damage_label)
	damage_label.text = str(get_amount())
	damage_label.offset_transform_enabled = true
	damage_label.offset_transform_position[1] = 60
	damage_column = damage_column_scene.instantiate()
	source_part.add_child(damage_column)

func destroy_intent_visuals():
	super()
	if damage_label != null:
		damage_label.queue_free()
		damage_label = null
	if damage_column != null:
		damage_column.queue_free()
		damage_column = null

func perform():
	if source_ship == null || source_part == null:
		printerr("Cannot perform Attack without source ship and source part")
		completed.emit()
		return
		
	source_part.connect("attack_anim_finished", _on_attack_anim_finished)
	source_ship.target_ship.connect("take_damage_finished", _on_target_take_damage_finished)
	if source_part.animation_player != null:
		source_part.animation_player.play(Constants.CANNON_FIRE_ANIM_NAME)
	else:
		_complete_attack()

func _on_attack_anim_finished():
	_complete_attack()

func _complete_attack():
	source_ship.target_ship.take_damage(source_part._global_pos, get_amount())

func _on_target_take_damage_finished():
	source_part.disconnect("attack_anim_finished", _on_attack_anim_finished)
	source_ship.target_ship.disconnect("take_damage_finished", _on_target_take_damage_finished)
	completed.emit()
