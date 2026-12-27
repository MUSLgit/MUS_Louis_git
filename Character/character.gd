extends Area2D
class_name Character

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var end_game_audio: AudioStreamPlayer = $EndGameAudio
@export var fire_fighter_front: CompressedTexture2D
@export var fire_fighter_back: CompressedTexture2D
@export var fire_fighter_left: CompressedTexture2D
@export var fire_fighter_right: CompressedTexture2D
@export var heal_value:=5.0

const WATER_STREAM_SCENE = preload("uid://bdbmb8kp484qe")

var max_speed:=300.0
var min_speed:=100.0
var hose: Line2D = null
var hydrant_linkable : Hydrant = null
var hydrant_linked : Hydrant = null
var water_stream : WaterStream = null
var max_health:= 100.0
var damage_taken_trough_time:=0.0
var number_of_damage_sources:=0

#Health clamped & always udated in HUD + call end function if dead
var health:= 100.0:
	set(value):
		health = clampf(value,0,max_health)
		HUD.update_hud_health(health)
		if value<= 0:
			game_over()

#Position can't be out of screen & if connected to an hydrant, movement is limited by hose size + call character texture change (link to direction)
var move_target:Vector2 :
	set(value):
		var target:= Vector2(clampf(value.x,30,1125),clampf(value.y,80,600))
		if hose:
			var offset:Vector2 = target - hydrant_linked.global_position
			target = hydrant_linked.global_position + offset.limit_length(hydrant_linked.radius)
		move_target = target
		change_direction_texture(move_target)

#Limit the water range from character to max pressure
var watering_target:Vector2 :
	set(value):
		var offset:Vector2 = value - global_position
		watering_target = global_position + offset.limit_length(hydrant_linked.pressure)

#As the speed is growing with distance, avoid to be 0 and higher than maximum
var speed:=300.0:
	set(value):
		speed = min(min_speed+value,max_speed)

func _ready() -> void:
	#link signal from hydrants in scene to func
	for hydrant in get_tree().get_nodes_in_group("Hydrants"):
		hydrant.character_in_range.connect(hydrant_overlap)
	#avoid hose to be top of the character sprite
	sprite_2d.z_index = 1
	#avoid start moving to 0:0
	move_target = global_position
	#setup healtbar value
	HUD.update_hud_health(health)

func _process(delta: float) -> void:
	#update move target
	if Input.is_action_pressed('Move'):
		move_target =  get_global_mouse_position()
	#update speed (decreases if close)
	speed = (move_target-global_position).length()
	#move
	global_position = global_position.move_toward(move_target,speed*delta)
	#update link between character & hydrant (hose)
	if hose:
		hose.set_point_position(1,global_position)
	#update water stream position
	if is_instance_valid(water_stream) && Input.is_action_pressed("Watering"):
		watering_target = get_global_mouse_position()
		water_stream.update_stream(global_position,watering_target)
	#update health
	if number_of_damage_sources>0:
		update_health(delta)
	elif HUD.difficulty==HUD.difficulty_names.EASY&&health!=max_health:
		health += heal_value*delta

#change the sprite to look the direction of movement
func change_direction_texture(target:Vector2):
		var direction:=target-global_position
		if absf(direction.y)>=absf(direction.x):
			if direction.y>=0:
				sprite_2d.texture = fire_fighter_front
			else:
				sprite_2d.texture = fire_fighter_back
		else:
			if direction.x>0:
				sprite_2d.texture = fire_fighter_right
			else:
				sprite_2d.texture = fire_fighter_left

# link to signal, use to authorize connection swap with hydrant
func hydrant_overlap(hydrant:Hydrant,can_connect:bool):
	if can_connect && not hydrant_linkable:
		hydrant_linkable = hydrant
	else: 
		hydrant_linkable = null

#manage creation & deletion of hydrant link & water stream on input
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("OnOffAttach"):
		hydrant_linker()
	if event.is_action_pressed("Watering") and hydrant_linked:
		water_stream = WATER_STREAM_SCENE.instantiate()
		add_child(water_stream)
	elif event.is_action_released("Watering") and water_stream:
		water_stream.free()
		water_stream = null

#Create & delete hydrant link and save the hydrant in local to get its parameters 
func hydrant_linker():
	if hydrant_linkable:
		hydrant_linked = hydrant_linkable
		if not hose:
			create_hose(hydrant_linked.global_position,global_position)
			hydrant_linked.connect_to_character()
		elif hose.get_point_position(0)==hydrant_linked.global_position:
			hose.free()
			hose = null
			hydrant_linked.disconnect_to_character()
			hydrant_linked = null
		else :
			return

#create and setup the hose
func create_hose(hydrant_position,character_position):
	hose = Line2D.new()
	hose.width = 5.0
	hose.add_point(hydrant_position)
	hose.add_point(character_position)
	hose.default_color = Color.DARK_KHAKI
	hose.top_level = true
	add_child(hose)

#link in signal (in world) set the damage & number of damage sources
func damage_over_time_setter(active:int,damage:float):
	number_of_damage_sources+= active
	damage_taken_trough_time+= damage*active
	HUD.is_in_pain(number_of_damage_sources)

#Update health
func update_health(delta:float):
	health -= damage_taken_trough_time*delta

#End game
func game_over():
	end_game_audio.play()
	hide()
	HUD.end_game()
