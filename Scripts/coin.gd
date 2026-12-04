# This is the script for the coin

extends Area2D

# This is to avoid hard coding
@export var speed: float = 500.0

# This makes the coins move
func _process(delta: float) -> void:
	position.x -= speed * delta
	print(global.position)
# This makes them collectable
func _on_body_entered(body: Node2D) -> void:
	queue_free()
