extends Fire
class_name WildeFire

@export var speed: float = 100.0
var direction: Vector2 = Vector2.ZERO
var timer: float = 0.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	burning_damage = 50.0
	super() # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta)
	randf()
	timer -= delta
	if timer <= 0.0:
		generate_random_direction()
	global_position = global_position+direction*speed*delta

func generate_random_direction() -> void:
	var random_angle: float = randf() * TAU #2PI
	direction = Vector2.from_angle(random_angle)
	timer = randf_range(0.2,1.0)
