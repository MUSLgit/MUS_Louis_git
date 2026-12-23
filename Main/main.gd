extends Node


@onready var start_button: Button = %StartButton
@onready var quit_button: Button = %QuitButton
@export var world: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_button.button_down.connect(start_new_lvl) #no () otherwise connect will wait for an argument?
	quit_button.button_down.connect(exit_game)
	HUD.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_new_lvl():
	HUD.restart()
	get_tree().change_scene_to_packed(world)
	
func exit_game():
	get_tree().quit()
