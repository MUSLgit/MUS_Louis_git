extends Area2D
class_name Hydrant

@onready var connect_audio: AudioStreamPlayer = $ConnectAudio
@onready var disconnect_audio: AudioStreamPlayer = $DisconnectAudio
@export var radius:float =200.0
@export var pressure:float =80.0

signal character_in_range(hydrant: Hydrant,can_connect: bool)

var has_water:= true

func _ready() -> void:
	area_entered.connect(area_start_overlap)
	area_exited.connect(area_stop_overlap)

func area_start_overlap(area: Area2D):
	if area is Character:
			character_in_range.emit(self,true)

func area_stop_overlap(area: Area2D):
	if area is Character:
		character_in_range.emit(self,false)

func connect_to_character():
	connect_audio.play()

func disconnect_to_character():
	disconnect_audio.play()
