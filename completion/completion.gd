extends Control

@export var start_run_scene: PackedScene = load("res://fight/fight.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MarginContainer/VBoxContainer/OutcomeLabel.text = "Victory" if Player.victory else "Defeat"
	$MarginContainer/VBoxContainer/TurnsLabel.text = "Turns: " + str(Player.turn_count)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("end_turn"):
		get_tree().change_scene_to_packed(start_run_scene)
