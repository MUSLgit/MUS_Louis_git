extends Area2D
class_name Character

var move_target:=global_position

var speed:=75.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed('Move'):
		move_target =  get_global_mouse_position()
	global_position = global_position.move_toward(move_target,speed*delta)

	
