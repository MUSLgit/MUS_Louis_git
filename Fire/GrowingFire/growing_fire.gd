extends Fire
class_name GrowingFire

var growing_speed:=Vector2(0.05,0.05)

#add the growing
func _process(delta: float) -> void:
	super(delta)
	if not is_watered:
		scale=scale+delta*growing_speed
