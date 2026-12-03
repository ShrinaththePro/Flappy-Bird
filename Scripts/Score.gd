extends Area2D



func _on_body_entered(body: Node2D) -> void:
	get_tree().current_scene.score += 1
	get_tree().current_scene.get_node("Score").text = str(get_tree().current_scene.score)


func _process(delta: float) -> void:
	pass


	
