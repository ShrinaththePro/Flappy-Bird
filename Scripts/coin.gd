# This is the script for the coin
extends Area2D

# This is to avoid hard coding
# When this value is negative and position is negative, it doesnt move, but when positive, move wrong way.
@export var speed: float = 100.0
@onready var coin: Area2D = $"."
@onready var timer: Timer = $"../../../Timer2/Timer"

# This makes the coins move
func _process(delta: float) -> void:
	position.x += speed * delta
# This makes them collectable
func _on_body_entered(body: Node2D) -> void:
	queue_free()
	$Timer.time_left + 5.0
	get_tree().current_scene.score += 1
	get_tree().current_scene.get_node("Score").text = str(get_tree().current_scene.score)
