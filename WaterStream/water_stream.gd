extends Area2D
class_name WaterStream

@onready var line_2d: Line2D = $Line2D
@onready var sprite_2d: Sprite2D = $Sprite2D
var change_over_anim:bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	line_2d.top_level = true



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	water_animation(delta)


func update_stream(character_position:Vector2,target:Vector2):
	global_position = target
	line_2d.set_point_position(0,character_position)
	line_2d.set_point_position(1,target)

func water_animation(delta):
		if change_over_anim:
			sprite_2d.modulate.a = sprite_2d.modulate.a-delta*randi_range(1,2)
			if sprite_2d.modulate.a<0.5:
				change_over_anim = not change_over_anim
		else:
			sprite_2d.modulate.a = sprite_2d.modulate.a+delta*randi_range(1,2)
			if sprite_2d.modulate.a>0.9:
				change_over_anim = not change_over_anim
