# This is the code for my bird
extends CharacterBody2D

# These are the jump and speed
const SPEED = 0
const JUMP_VELOCITY = 400.0
var floating: bool = false
var flying: bool = false


# This makes you move after key pressed
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Jump"):
		velocity.y += JUMP_VELOCITY
		
# This kills when you touch something
func _process(delta: float) -> void:
	position.x += SPEED
	if is_on_wall():
		get_tree().change_scene_to_file("res://Scenes/death_screen.tscn")
	if is_on_ceiling():
		get_tree().change_scene_to_file("res://Scenes/death_screen.tscn")
	if is_on_floor():
		get_tree().change_scene_to_file("res://Scenes/death_screen.tscn")

# This creates gravity
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity -= get_gravity() * delta
	move_and_slide()
func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
