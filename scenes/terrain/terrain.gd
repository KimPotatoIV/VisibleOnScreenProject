extends Node2D

##################################################
const SCREEN_SIZE: Vector2 = Vector2(640.0, 360.0)

var parallax_node: Parallax2D

##################################################
func _ready() -> void:
	parallax_node = $Parallax2D
	parallax_node.repeat_size = SCREEN_SIZE
