# This is the code for the quit button
extends Button

func _on_button_down() -> void:
	get_tree().quit()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		get_tree().quit()

func _ready() -> void:
	$".".grab_focus.call_deferred()
