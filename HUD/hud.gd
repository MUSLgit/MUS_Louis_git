extends CanvasLayer
#Global Scene, must be hidden in menues


@onready var health_bar: TextureProgressBar = $HealthTextureProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_hud_health(health:float):
	health_bar.value=health
