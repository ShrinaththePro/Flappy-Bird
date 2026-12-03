# This is to make the background move
extends TileMapLayer


@export var speed: float = 5.0

func _process(delta: float) -> void:
	position.x -= speed
