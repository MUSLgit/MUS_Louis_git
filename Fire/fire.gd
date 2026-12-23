extends Area2D
class_name Fire

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var end_fire_audio: AudioStreamPlayer = $EndFireAudio

signal fire_extinguish
signal burn(active:int,damage:float)
var burning_damage:= 25

var is_watered:= false
var min_scale:= 0.2
var max_scale:= 0.6
var change_over_anim:bool
var extinction_speed:=Vector2.ONE*0.15

var fade_progress:=0.0
var fade_time:=0.5 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(area_start_overlap)
	area_exited.connect(area_stop_overlap)
	end_fire_audio.finished.connect(queue_free)
	
	#set a random scale at start
	var start_scale = randf_range(min_scale,max_scale)
	scale = Vector2(start_scale,start_scale) # Replace with function body.
	#set a random start rotation
	rotate(PI/16*randf())
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	animate_flame(delta)
	
	if is_watered:
		reduce_fire(delta)
	


func animate_flame(delta):
	if change_over_anim:
		rotate(PI/8*delta)
		if rotation>PI/16:
			change_over_anim = false
	else:
		rotate(-PI/8*delta)
		if rotation<-PI/16:
			change_over_anim = true

func reduce_fire(delta):
	if scale<Vector2.ONE*min_scale:
		fade_progress+=delta/fade_time
		modulate.a = lerp(1.0, 0.2, ease(min(1,fade_progress),0.5))
	else:
		scale = scale-extinction_speed*delta
	if fade_progress>=fade_time:
		end_fire()
		
	

func area_start_overlap(area: Area2D):
	# Signal the collided objectID
	if area is WaterStream: 
			is_watered = true
	if area is Character:
		burn.emit(1,burning_damage)

func area_stop_overlap(area: Area2D):
	# Signal the collided objectID
	if area is WaterStream:
		is_watered = false
	if area is Character:
		burn.emit(-1,burning_damage)
		
func end_fire():
	fire_extinguish.emit()
	hide()
	area_entered.disconnect(area_start_overlap)
	area_exited.disconnect(area_stop_overlap)
	is_watered = false
	burn.emit(-1,burning_damage)
	end_fire_audio.play()
