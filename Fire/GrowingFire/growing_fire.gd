extends Fire
class_name GrowingFire

# Called when the node enters the scene tree for the first time.
var growing_speed:=Vector2(0.05,0.05)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta)
	if not is_watered:
		scale=scale+delta*growing_speed
	
