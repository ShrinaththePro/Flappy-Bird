extends StaticBody2D

@onready var timer: Timer = $Timer



func _on_body_entered(body: Node2D) -> void:
	await get_tree().create_timer(2).timeout
	get_tree().reload_current_scene()
