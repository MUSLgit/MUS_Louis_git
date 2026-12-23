extends Area2D
class_name Hydrant

signal character_in_range(hydrant: Hydrant,can_connect: bool)
var has_water:= true #for later to add water grid & vlv
@export var radius:float =200.0
@export var pressure:float =80.0
@onready var connect_audio: AudioStreamPlayer = $ConnectAudio
@onready var disconnect_audio: AudioStreamPlayer = $DisconnectAudio

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(area_start_overlap) # Resarsh : Bind can add an argument
	area_exited.connect(area_stop_overlap)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# 2 fuction to be futureproof
func area_start_overlap(area: Area2D):
	# Signal the collided objectID
	if area is Character: #later : must deactivate the hydrant if fire on it?
			character_in_range.emit(self,true)

func area_stop_overlap(area: Area2D):
	# Signal the collided objectID
	if area is Character:
		character_in_range.emit(self,false)


func connect_to_character():
	connect_audio.play()

func disconnect_to_character():
	disconnect_audio.play()
