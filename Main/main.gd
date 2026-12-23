extends Node


@onready var start_button: Button = %StartButton
@onready var quit_button: Button = %QuitButton
@export var world: PackedScene
@onready var difficulty_option_button: OptionButton = $VBoxContainer/DifficultyOptionButton




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_button.button_down.connect(start_new_lvl) #no () otherwise connect will wait for an argument?
	quit_button.button_down.connect(exit_game)
	HUD.hide()
	
	for key in HUD.difficulty_names.keys():
		difficulty_option_button.add_item(key)
	difficulty_option_button.item_selected.connect(set_difficulty)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_new_lvl():
	HUD.restart()
	get_tree().change_scene_to_packed(world)
	
func exit_game():
	get_tree().quit()

func set_difficulty(index:int):
	HUD.difficulty = index
