extends CanvasLayer
#Global Scene, must be hidden in menues


@onready var health_bar: TextureProgressBar = $HealthTextureProgressBar
@onready var fire_label: Label = $PanelContainer/VBoxContainer/HBoxContainer2/FireLabel
@onready var score_label: Label = $PanelContainer/VBoxContainer/HBoxContainer/ScoreLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_hud_health(health:float):
	health_bar.value=health

func update_hud_score(score:int):
	score_label.text = str(score)
func update_hud_fire_count(fire_count:int):
	fire_label.text = str(fire_count)
