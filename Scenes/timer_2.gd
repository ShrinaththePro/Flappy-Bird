extends Label

@onready var timer: Timer = $Timer
@onready var timer_2: Label = $"."

func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()

func _process(delta: float) -> void:
	text = str(ceil(timer.time_left))
	timer_2.text = text
	if text >= "5":
		print("what an unpro")
