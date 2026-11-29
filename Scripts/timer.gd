extends Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start()


func _on_timeout() -> void:
	get_tree().reload_current_scene()
