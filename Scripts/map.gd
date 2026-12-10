extends Node

# So I wanted to change the names of these to be more bett

@export var scroll_speed: float = 150.0

@onready var background: TileMapLayer = $Background
@onready var background_3: TileMapLayer = $Background3
@onready var ground1: TileMapLayer = $Ground2
@onready var ground2: TileMapLayer = $Ground3
const GROUND_WIDTH: float = 13024
const BACKGROUND_WIDTH: float = 6512

func _process(delta: float) -> void:

	# Move terrain
	ground1.position.x -= scroll_speed * delta
	ground2.position.x -= scroll_speed * delta

	# Move background
	background.position.x -= scroll_speed * delta
	background_3.position.x -= scroll_speed * delta


	# Recycle terrain
	if ground1.position.x + GROUND_WIDTH <= 0:
		ground1.position.x = ground2.position.x + GROUND_WIDTH

	if ground2.position.x + GROUND_WIDTH <= 0:
		ground2.position.x = ground1.position.x + GROUND_WIDTH


	# Recycle background
	if background.position.x + BACKGROUND_WIDTH <= 0:
		background.position.x = background_3.position.x + BACKGROUND_WIDTH

	if background_3.position.x + BACKGROUND_WIDTH <= 0:
		background_3.position.x = background.position.x + BACKGROUND_WIDTH
