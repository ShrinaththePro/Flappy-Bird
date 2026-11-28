extends Node

@onready var timer: Timer = $Timer

func _ready() -> void:
	timer.start()
	
func _on_timer_timeout():
	get_tree(.reload_current_scene())
