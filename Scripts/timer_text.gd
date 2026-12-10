# This is the code for the Timer Overlay
extends Label

# These are the variables
#@onready var timer: Timer = $Timer
#@onready var timer_2: Label = $"."
@onready var timer_2: Label = $"."
@onready var timer: Timer = $"Game Timer"

# This resets the game after time is up
func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()

# This changes the text overlay's text
func _process(delta: float) -> void:
	text = str(ceil(timer.time_left))
	timer_2.text = text
