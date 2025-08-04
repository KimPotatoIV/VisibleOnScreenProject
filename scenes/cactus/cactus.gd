extends Area2D

##################################################
var visible_notifier_node: VisibleOnScreenNotifier2D
var animated_sprite_node: AnimatedSprite2D
var collision_shape_node: CollisionShape2D

##################################################
func _ready() -> void:
	visible_notifier_node = $VisibleOnScreenNotifier2D
	visible_notifier_node.screen_entered.connect(_on_screen_entered)
	visible_notifier_node.screen_exited.connect(_on_screen_exited)
	
	animated_sprite_node = $AnimatedSprite2D
	collision_shape_node = $CollisionShape2D

##################################################
func _on_screen_entered() -> void:
	print("entered")
	
	set_physics_process(true)
	set_process(true)
	animated_sprite_node.play()
	collision_shape_node.set_deferred("disabled", false)

##################################################
func _on_screen_exited() -> void:
	print("exited")
	
	set_physics_process(false)
	set_process(false)
	animated_sprite_node.stop()
	collision_shape_node.set_deferred("disabled", true)
