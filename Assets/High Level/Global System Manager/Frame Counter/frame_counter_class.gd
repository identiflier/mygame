extends Node3D
class_name FrameCounter

signal current_frame_signal

var current_frame: int = 0
var highest_frame_reached: int = 0

func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	current_frame += 1
	if current_frame > highest_frame_reached:
		highest_frame_reached = current_frame


func reset_frame_count():
	current_frame = 0

func reset_highest_frame_reached():
	highest_frame_reached = 0

func set_frame_count(num: int):
	current_frame = num

func get_current_frame():
	return current_frame
