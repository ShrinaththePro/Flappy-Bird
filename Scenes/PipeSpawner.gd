extends Node2D

@onready var pipes: Node2D = $"."
@export var timer: Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		var random_cooldown = randf_range(1,5)
		var random_height = randf_range(375, -385)
		var pipe_copy = pipes.duplicate()
		pipes.position.y = random_height
		print(random_cooldown)
		await get_tree().create_timer(random_cooldown).timeout
