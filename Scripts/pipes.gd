# This is the code for the pipe
extends Node2D

@onready var bird = get_tree().current_scene.get_node("Flappy Bird")
@export var speed: float = 200.0

# This deletes the pipe after a certain distance and moves the pipes
func _process(delta: float) -> void:
	position.x -= speed * delta
	if position.x <= bird.global_position.x - 400:
		queue_free()
