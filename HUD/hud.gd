extends CanvasLayer
#Global Scene, must be hidden in menues


@onready var health_bar: TextureProgressBar = $HealthTextureProgressBar
@onready var fire_label: Label = %FireLabel
@onready var score_label: Label = %ScoreLabel
@onready var pause_button: Button = $PauseButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause_button.button_down.connect(pause_button_down)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_hud_health(health:float):
	health_bar.value=health

func update_hud_score(score:int):
	score_label.text = str(score)
func update_hud_fire_count(fire_count:int):
	fire_label.text = str(fire_count)

func pause_button_down(): #button must be on always mod (i've put the HUD on always) & focus must be None. otherwise space will pause too
	get_tree().paused = not get_tree().paused
	if get_tree().paused:
		pause_button.text = "Resume"
	else:
		pause_button.text = "Pause"
