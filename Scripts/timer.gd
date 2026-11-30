extends Node

#const coin_scene = preload("res://Scenes/coin_maker.tscn")

@onready var timer: Timer = $Timer
const coin_scene = preload("res://Scenes/THE COIN.tscn")
@export var speed: float = 200.0

func _ready() -> void:
	timer.start()
	while true:
		await get_tree().create_timer(2).timeout
		spawn_coin()

func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()

func spawn_coin():
	while true:
		print("Spawning coins")
		var random_cooldown = randf_range(1.5, 2.5)
		var random_height = randf_range(-385, 375)
		var random_width = randf_range(-385, 375)
		
		var coin_copy = coin_scene.instantiate()
		add_child(coin_copy)
		
		coin_copy.position = Vector2(635, random_height)
		await get_tree().create_timer(random_cooldown).timeout
