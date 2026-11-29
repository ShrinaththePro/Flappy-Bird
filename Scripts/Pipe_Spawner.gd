extends Node2D

@onready var the_big_pipe: Node2D = $"The Big Pipe"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_pipe()

		
func spawn_pipe():
	while true:
		var random_cooldown = randf_range(1,5)
		var random_height = randf_range(-385, 375)
		var pipe_copy = the_big_pipe.duplicate()
		add_child(pipe_copy)
		pipe_copy.position.y = random_height
		pipe_copy.position.x = 635
		await get_tree().create_timer(random_cooldown).timeout
