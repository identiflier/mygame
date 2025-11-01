extends Character
 
func _ready() -> void:
	time_loop_manager.time_loop_reset.connect(_on_time_loop_reset)
	initial_transform = transform
	data_recorder.data_type = 1 #Dictionary


func _physics_process(delta: float) -> void:
	character_physics_process(delta)
			
func _on_time_loop_reset():
	transform = initial_transform
	pivot_x.rotation = Vector3.ZERO
	pivot_y.rotation = Vector3.ZERO
	velocity = Vector3.ZERO
