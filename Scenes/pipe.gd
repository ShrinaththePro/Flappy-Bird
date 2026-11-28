extends Area2D

@onready var timer: Timer = $Timer



func _on_body_entered(body: Node2D) -> void:
	Engine.time_scale = 0.0001
	await get_tree().create_timer(2).timeout
	get_tree().reload_current_scene()
