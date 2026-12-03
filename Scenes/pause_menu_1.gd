extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	get_tree().paused = false

func _on_pressed() -> void:
	get_tree().paused = true
	visible = true
	
func _input(event:InputEvent) -> void:
	if Input.is_action_just_pressed("menu"):
		if get_tree().paused:
			visible = false
			get_tree().paused = false
		else:
			visible = true
			get_tree().paused = true
