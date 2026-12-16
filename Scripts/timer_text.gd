extends Label

const BOTSMATIC_FONT = preload("res://Fonts/BotsmaticDemo-MXOr.ttf")

@onready var timer: Timer = $"Game Timer"

func _ready() -> void:
	add_theme_font_override("font", BOTSMATIC_FONT)

func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/death_screen.tscn")

func _process(_delta: float) -> void:
	text = str(int(ceil(timer.time_left)))
