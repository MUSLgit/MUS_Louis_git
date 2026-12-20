extends Area2D
class_name Character

@onready var sprite_2d: Sprite2D = $Sprite2D
@export var fire_fighter_front: CompressedTexture2D
@export var fire_fighter_back: CompressedTexture2D
@export var fire_fighter_left: CompressedTexture2D
@export var fire_fighter_right: CompressedTexture2D

#enum direction {left,right,up,down}
var max_speed:=300.0
var min_speed:=100.0

var move_target:Vector2 :
	set(value):
		move_target = Vector2(clampf(value.x,30,1125),clampf(value.y,80,600))
		change_direction_texture(move_target)
		
var speed:=300.0:
	set(value):
		speed = min(min_speed+value,max_speed)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for hydrant in get_tree().get_nodes_in_group("Hydrants"):
		hydrant.character_in_range.connect(hydrant_overlap)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed('Move'):
		move_target =  get_global_mouse_position()
	speed = (move_target-global_position).length()
	global_position = global_position.move_toward(move_target,speed*delta)

	
func change_direction_texture(target:Vector2):
	#Set the "look at" animation by changing the texture of the sprite
	#Checked on the internet that it is ok to do this (the exported var preload the texture so it's not load again and again)
		var direction:=target-global_position
		if absf(direction.y)>=absf(direction.x):
			if direction.y>=0:
				sprite_2d.texture = fire_fighter_front
			else:
				sprite_2d.texture = fire_fighter_back
		else:
			if direction.x>0:
				sprite_2d.texture = fire_fighter_right
			else:
				sprite_2d.texture = fire_fighter_left

func hydrant_overlap(hydrant:Hydrant,can_connect:bool):
	print('hydrant overlap : '+str(can_connect))
