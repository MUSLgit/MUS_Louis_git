extends Fire
class_name WildeFire

@export var speed:= 100.0
@onready var visible_on_screen_notifier_2d: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D

var direction:= Vector2.ZERO
var timer:= 0.0

func _ready() -> void:
	burning_damage = 50.0
	super()
	visible_on_screen_notifier_2d.screen_exited.connect(_on_visible_on_screen_notifier_2d_screen_exited)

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
	speed=100.0

#change to opposit direction if exit the screen
func _on_visible_on_screen_notifier_2d_screen_exited():
	direction = -direction
	speed*=2
