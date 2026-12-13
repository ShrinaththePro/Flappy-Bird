# This is the code for changing the score
extends Area2D

# This accesses the level script and turns the score up and changes the text overlay score
func _on_body_entered(body: Node2D) -> void:
	get_tree().current_scene.score += 1
	get_tree().current_scene.get_node("Score").text = str(get_tree().current_scene.score)
