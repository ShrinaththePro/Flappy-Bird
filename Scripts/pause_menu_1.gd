# This is the code for pause menu

extends CanvasLayer

# This disables the pause menu at start
func _ready() -> void:
	visible = false
	get_tree().paused = false

# This makes it so that when you click the resume button, it resumes the game
func _on_pressed() -> void:
	get_tree().paused = true
	visible = true
	
# This makes it so that when you press the escape button it toggles pause on and off
func _input(event:InputEvent) -> void:
	if Input.is_action_just_pressed("menu"):
		if get_tree().paused:
			visible = false
			get_tree().paused = false
		else:
			visible = true
			get_tree().paused = true
