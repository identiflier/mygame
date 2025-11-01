extends CharacterBody3D
class_name Character


@export var global_system_manager: Node3D
@export var data_recorder: DataRecorder
@export var speed = 5.0
@export var jump_velocity = 4.5

@onready var frame_counter: FrameCounter = global_system_manager.frame_counter
@onready var time_loop_manager: TimeLoopManager = global_system_manager.time_loop_manager

var move_vector = Vector2.ZERO
var space_pressed = false
var initial_transform: Transform3D
var highest_recorded_frame = 0

@onready var pivot_y = $PivotY
@onready var pivot_x = $PivotY/PivotX
@onready var cam = $PivotY/PivotX/Camera3D
@onready var look_pointer = $PivotY/PivotX/Camera3D/LookPointer


func _on_time_loop_reset():
	#reset this character's transform information
	transform = initial_transform
	pivot_x.rotation = Vector3.ZERO
	pivot_y.rotation = Vector3.ZERO
	velocity = Vector3.ZERO

func character_physics_process(delta: float):
	add_gravity(delta)
	handle_jump()
	handle_movement()
	move_and_slide()
	data_recorder_logic()

#this could be its own node
func add_gravity(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

#this could be its own node
func handle_jump():
	if space_pressed and is_on_floor():
		velocity.y = jump_velocity
		space_pressed = false

#this could be its own node(?)
func handle_movement():
	var input_dir = move_vector
	var direction = (pivot_y.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction && get_parent().currently_controlled_character == self:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

#should this go into the data_recorder node?
func data_recorder_logic():
	if get_parent().get_currently_controlled_character() == self:
		var collected_data = {}
		
		var look_data = Vector2.ZERO
		look_data.x = pivot_x.rotation.x
		look_data.y = pivot_y.rotation.y
		
		
		
		collected_data["transform origin"] = transform.origin
		collected_data["look rotation"] = look_data
		
		data_recorder.add_data(collected_data, str(frame_counter.get_current_frame()))
		
		if frame_counter.get_current_frame() > highest_recorded_frame:
			highest_recorded_frame = frame_counter.get_current_frame()
	
	else:
		#playback logic goes here
		if highest_recorded_frame > frame_counter.get_current_frame():
			var frame_data = data_recorder.get_data()[str(frame_counter.get_current_frame())]
			transform.origin = frame_data["transform origin"]
			var look_vector: Vector2 = frame_data["look rotation"]
			pivot_x.rotation.x = look_vector.x
			pivot_y.rotation.y = look_vector.y

func send_move_vector(vector: Vector2):
	move_vector = vector

func send_space_press():
	space_pressed = true
	
func send_mouse_movement(movement: Vector2):
	update_look_direction(movement)

func update_look_direction(motion:Vector2):
	pivot_y.rotate_y(-motion.x * 0.001)
	pivot_x.rotate_x(-motion.y * 0.001)
	pivot_x.rotation.x = clamp(pivot_x.rotation.x, deg_to_rad(-90), deg_to_rad(90))
