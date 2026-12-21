extends Area2D
class_name Fire

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D


var min_scale:= 0.2
var max_scale:= 0.8
var change_over_anim:=true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var start_scale = randf_range(min_scale,max_scale)
	scale = Vector2(start_scale,start_scale) # Replace with function body.
	print(scale, " ", global_position)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if change_over_anim:
		rotate(PI/8*delta)
		if rotation>PI/16:
			change_over_anim = false
	else:
		rotate(-PI/8*delta)
		if rotation<-PI/16:
			change_over_anim = true
