extends Area2D
class_name WaterStream

@onready var line_2d: Line2D = $Line2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	line_2d.top_level = true



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_stream(character_position:Vector2,target:Vector2):
	global_position = target
	line_2d.set_point_position(0,character_position)
	line_2d.set_point_position(1,target)
