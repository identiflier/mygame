extends Node3D

#todo:
#tidy up organization and code

@export var frame_counter: FrameCounter
@export var time_loop_manager: TimeLoopManager
@export var object_manager: ObjectManager

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	process_inputs()
		
func process_inputs():
	pass

func on_escape_pressed():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
