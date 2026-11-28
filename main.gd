extends Node

func _ready():
	$Label.text = "Shrinath is a Pro"
	$Label.modulate = Color.MAROON
	
func _input(event):
	if event.is_action_pressed("Jump"):
		$Label.modulate = Color.MISTY_ROSE
	if event.is_action_released("Jump"):
		$Label.modulate = Color.MAROON
