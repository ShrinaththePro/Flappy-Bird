# This is the code for the quit button
extends Button

func _on_button_down() -> void:
	get_tree().quit()
