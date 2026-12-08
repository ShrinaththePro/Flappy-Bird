# This is the script for the coin
extends Area2D

# This is to avoid hard coding
# When this value is negative and position is negative, it doesnt move, but when positive, move wrong way.
@export var speed: float = 0.0
@onready var coin: Area2D = $"."
@onready var timer: Timer = $"../../Timer2/Timer"

# This makes the coins move
func _process(delta: float) -> void:
	position.x -= 500 * delta
	position.y -= 0 * delta
# This makes them collectable
func _on_body_entered(body: CharacterBody2D) -> void:
	timer.start(timer.time_left +  10.0)

	queue_free()
