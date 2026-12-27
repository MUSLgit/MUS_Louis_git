extends Node

@onready var start_button: Button = %StartButton
@onready var quit_button: Button = %QuitButton
@onready var difficulty_option_button: OptionButton = $VBoxContainer/DifficultyOptionButton
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var world: PackedScene

func _ready() -> void:
	start_button.button_down.connect(start_new_lvl)
	quit_button.button_down.connect(exit_game)
	HUD.hide()
	#setup difficutly button texts possibilities 
	for key in HUD.difficulty_names.keys():
		difficulty_option_button.add_item(key)
	difficulty_option_button.item_selected.connect(set_difficulty)
	animated_sprite_2d.play("Menu")

func start_new_lvl():
	HUD.restart()
	get_tree().change_scene_to_packed(world)
	
func exit_game():
	get_tree().quit()

func set_difficulty(index:int):
	HUD.difficulty = index
