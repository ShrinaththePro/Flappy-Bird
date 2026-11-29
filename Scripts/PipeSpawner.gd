extends Node2D

@onready var pipes: Node2D = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_pipe()

		
func spawn_pipe():
	var random_cooldown = randf_range(1,5)
	var random_height = randf_range(375, -385)
	var pipe_copy = pipes.duplicate()
	add_child(pipe_copy)
	pipe_copy.position.y = random_height
	pipe_copy.position.x = 635
	await get_tree().create_timer(random_cooldown).timeout
