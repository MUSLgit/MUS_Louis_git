extends CanvasLayer
#Global Scene, must be hidden in menues

@export var main_scene: PackedScene
@onready var health_bar: TextureProgressBar = $HealthTextureProgressBar
@onready var fire_label: Label = %FireLabel
@onready var score_label: Label = %ScoreLabel
@onready var pause_button: Button = $PauseButton
@onready var menu_button: Button = $MenuButton
@onready var game_over_label: Label = $GameOverLabel
@onready var pain_sprite: Sprite2D = $PainSprite2D

enum difficulty_names {EASY,MEDIUM,HARD}
var difficulty:int = difficulty_names.EASY
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause_button.pressed.connect(pause_button_down)
	menu_button.pressed.connect(menu_button_down)
	menu_button.hide()
	game_over_label.hide()
	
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
		menu_button.show()
	else:
		pause_button.text = "Pause"
		menu_button.hide()
		
func menu_button_down():
	pause_button_down()	
	get_tree().change_scene_to_packed(main_scene) #feasible by to_file("string_path") too instead of @export
	
func end_game():
	pause_button_down()
	pause_button.hide()
	game_over_label.show()
	
func restart():
	show()
	pause_button.show()
	game_over_label.hide()
	
func is_in_pain(active:int): 
	var pain_gradient: Gradient = pain_sprite.texture.gradient
	pain_gradient.set_offset(0, clampf(1.0-1/float(active*2), 0.0, 0.6))
	
