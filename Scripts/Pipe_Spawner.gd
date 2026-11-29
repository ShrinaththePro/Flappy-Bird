extends Node2D

const pipe_scene = preload("res://Scenes/Pipes.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_pipe()

		
func spawn_pipe():
	while true:
		var random_cooldown = randf_range(1,5)
		var random_height = randf_range(-385, 375)
		
		var pipe_copy = pipe_scene.instantiate()
		add_child(pipe_copy)
		
		pipe_copy.position = Vector2(635, random_height)
		await get_tree().create_timer(random_cooldown).timeout
