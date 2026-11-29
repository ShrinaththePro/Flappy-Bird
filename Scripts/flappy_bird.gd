extends CharacterBody2D


const SPEED = 1.0
const JUMP_VELOCITY = -200.0

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Jump"):
		velocity.y += JUMP_VELOCITY
		
func _process(delta: float) -> void:
	position.x += SPEED

func _physics_process(delta: float) -> void:
	 #Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta



	move_and_slide()


func _on_mouse_entered() -> void:
	get_tree().reload_current_scene()
