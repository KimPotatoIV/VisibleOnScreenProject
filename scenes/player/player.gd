extends CharacterBody2D

##################################################
const MOVING_SPEED = 100.0

var animated_sprite_node: AnimatedSprite2D

##################################################
func _ready() -> void:
	animated_sprite_node = $AnimatedSprite2D

##################################################
func _physics_process(delta: float) -> void:
	var x_direction: float = Input.get_axis("ui_left", "ui_right")
	if x_direction:
		velocity.x = x_direction * MOVING_SPEED
		if x_direction > 0:
			animated_sprite_node.flip_h = false
		elif x_direction < 0:
			animated_sprite_node.flip_h = true
	else:
		velocity.x = move_toward(velocity.x, 0, MOVING_SPEED)
	
	var y_direction: float = Input.get_axis("ui_up", "ui_down")
	if y_direction:
		velocity.y = y_direction * MOVING_SPEED
	else:
		velocity.y = move_toward(velocity.x, 0, MOVING_SPEED)

	move_and_slide()
