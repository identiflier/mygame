extends Node3D
class_name TimeLoopManager

signal time_loop_reset

@export var global_system_manager: Node3D
@export var frame_counter: FrameCounter
@export var object_manager: ObjectManager

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func reset_time_loop():
	frame_counter.reset_frame_count()
	object_manager.clear_all_tracked_bullets()
	time_loop_reset.emit()
	#test code---
	for item in time_loop_reset.get_connections():
		print(item)
	#------------
