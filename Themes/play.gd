# This is the code for the play button
extends Button

func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://Scenes/Game.tscn")

func _ready() -> void:
	$".".grab_focus.call_deferred()
