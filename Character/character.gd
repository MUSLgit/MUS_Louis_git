extends Area2D
class_name Character

@onready var sprite_2d: Sprite2D = $Sprite2D
@export var fire_fighter_front: CompressedTexture2D
@export var fire_fighter_back: CompressedTexture2D
@export var fire_fighter_left: CompressedTexture2D
@export var fire_fighter_right: CompressedTexture2D

#enum direction {left,right,up,down}

var move_target:Vector2 :
	set(value):
		move_target = Vector2(clampf(value.x,30,1125),clampf(value.y,80,600))
		var direction:=move_target-global_position
		if absf(direction.y)>absf(direction.x):
			if direction.y>0:
				sprite_2d.texture = fire_fighter_front
			else:
				sprite_2d.texture = fire_fighter_back
		else:
			if direction.x>0:
				sprite_2d.texture = fire_fighter_right
			else:
				sprite_2d.texture = fire_fighter_left
var speed:=300.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed('Move'):
		move_target =  get_global_mouse_position()
	global_position = global_position.move_toward(move_target,speed*delta)

	
