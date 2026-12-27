extends Node2D

@onready var fire_end_audio: AudioStreamPlayer = $FireEndAudio
@onready var character: Character = $Character
@export var advanced_fire_change:=0.7

const FIRE_SCENE = preload("uid://dwrvdnxfrbtj5")
const WILDE_FIRE_SCENE = preload("uid://8emxrudgk4hy")
const GROWING_FIRE_SCENE = preload("uid://dhe68sj2tkmw8")

var spawn_deltatime:=3.0
var spawn_timer:=0.0
var start_fire_count:=3
var min_spawntime:=0.5
var max_spawntime:=3.0

var fire_count:=0:
	set(value):
		HUD.update_hud_fire_count(value)
		fire_count=value

var score:=0:
	set(value):
		HUD.update_hud_score(value)
		score=value

func _ready() -> void:
	#generate fires at start
	for i in start_fire_count:
		var random_position:= generate_position()
		generate_fire(random_position)

#generate fire every random time (clamped)
func _process(delta: float) -> void:
	spawn_timer+=delta
	if spawn_timer>=spawn_deltatime:
		var random_position:= generate_position()
		generate_fire(random_position)
		spawn_timer=0.0
		spawn_deltatime = randf_range(min_spawntime,max_spawntime)


func generate_fire(spawn_position:Vector2):
	var fire: Fire
	var is_advanced:bool=randf()<advanced_fire_change
	#Generate different type of fire depending on difficulty and random
	match HUD.difficulty:
		HUD.difficulty_names.HARD:
			if is_advanced:
				fire = WILDE_FIRE_SCENE.instantiate()
			else:
				fire = GROWING_FIRE_SCENE.instantiate()
		HUD.difficulty_names.MEDIUM:
			if is_advanced:
				fire = GROWING_FIRE_SCENE.instantiate()
			else:
				fire = FIRE_SCENE.instantiate()
		HUD.difficulty_names.EASY:
			fire = FIRE_SCENE.instantiate()
	fire.global_position = spawn_position
	add_child(fire)
	#connect the fire signals to character & score updater
	fire.burn.connect(character.damage_over_time_setter)
	fire.fire_extinguish.connect(update_score)
	fire_count+=1

#generate a random position clamp in the screen + marging
func generate_position(avoid_player:=true)->Vector2:
	var viewport_rectangle: Rect2 = get_viewport_rect()
	var margin:= 50.0
	var fire_position:= Vector2(0.0, 0.0)
	#generate position until we're not on the character or we don't care
	while true:
		var x: float = randf_range(viewport_rectangle.position.x + margin, viewport_rectangle.end.x - margin)
		var y: float = randf_range(viewport_rectangle.position.y + margin, viewport_rectangle.end.y - margin)
		fire_position=  Vector2(x, y)
		if fire_position.distance_to(character.global_position)>=150.0 or not avoid_player:
			break
	return fire_position
	
func update_score():
	score+=1
	fire_count-=1
	fire_end_audio.play()
