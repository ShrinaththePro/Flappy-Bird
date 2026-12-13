# This controls the coin spawning and there is a lot to unpack
extends Node

# These are the variables
@onready var timer: Timer = $Timer
const coin_scene = preload("res://Scenes/coins.tscn")
@export var speed: float = 200.0
@export var speedy: float = 200
@onready var timer_pos: Node2D = $"."
var coin_copy = coin_scene.instantiate()
@onready var game_timer_overlay: Label = $"../Game Timer Overlay"

func spawn_coin():
	print("Spawning coins")
	# This is controlling certain spawn factors
	var random_cooldown = randf_range(1.5, 2.5)
	var random_height = randf_range(-385, 375)
	var random_width = randf_range(-385, 375)
	
	#  This creates a coin copy
	var coin_copy = coin_scene.instantiate()
	add_child(coin_copy)
	
	# This sets the coin copy's position
	coin_copy.position = Vector2(200, random_height)
	await get_tree().create_timer(random_cooldown).timeout


# This waits for a bit then spawns coins
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_PAUSABLE
	timer.start()
	while true:
		await get_tree().create_timer(5).timeout
		spawn_coin()
