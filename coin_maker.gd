extends Node


const pipe_scene = preload("res://Scenes/coin_maker.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_coin()

		
func spawn_coin():
	while true:
		print("Spawning coins")
		var random_cooldown = randf_range(1.5, 2.5)
		var random_height = randf_range(-385, 375)
		var random_width = randf_range(-385, 375)
		
		var coin_copy = pipe_scene.instantiate()
		add_child(coin_copy)
		
		coin_copy.position = Vector2(635, random_height)
		await get_tree().create_timer(random_cooldown).timeout
