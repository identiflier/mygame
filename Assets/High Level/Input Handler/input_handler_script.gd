extends Node3D

@export var global_system_manager: Node3D
@export var time_loop_manager: TimeLoopManager
@export var character_manager: Node3D
@export var player_controlled_characters: Node3D

var accumulated_mouse_motion = Vector2.ZERO


func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	player_controlled_characters.push_mouse_movement_to_ccc(accumulated_mouse_motion)
	accumulated_mouse_motion = Vector2.ZERO
	
	player_controlled_characters.push_move_vector_to_ccc(get_move_vector())
	


func _input(event: InputEvent) -> void:
	
	#capture mouse if mouse button input detected
	if event is InputEventMouseButton:
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		elif Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			if event.is_pressed():
				player_controlled_characters.push_click_to_ccc()
	
	#release mouse if escape key press detected
	elif event.is_action_pressed("escape"):
		global_system_manager.on_escape_pressed()
	
	elif event.is_action_pressed("1"):
		time_loop_manager.reset_time_loop()

	elif event.is_action_pressed("2"):
		player_controlled_characters.send_inputs([event])
		time_loop_manager.reset_time_loop()

		
	elif event.is_action_pressed("3"):
		player_controlled_characters.send_inputs([event])
		time_loop_manager.reset_time_loop()
		
	
	elif event is InputEventKey:
		if event.is_action_pressed("space"):
			if Input.is_action_just_pressed("space"):
				player_controlled_characters.push_space_press_to_ccc()


		
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		
		if event is InputEventMouseMotion:
			accumulated_mouse_motion += event.relative

func get_move_vector():
	var move_vector = Vector2.ZERO
	var will_get_move_direction = false
	
	#check whether move buttons are being pressed
	#----------
	if Input.is_action_pressed("left"):
		will_get_move_direction = true
	
	elif Input.is_action_pressed("right"):
		will_get_move_direction = true

	elif Input.is_action_pressed("forward"):
		will_get_move_direction = true

	elif Input.is_action_pressed("back"):
		will_get_move_direction = true
	#----------

	#if move buttons are pressed then get the movement vector
	if will_get_move_direction:
		move_vector = Input.get_vector("left", "right", "forward", "back")
		
	return move_vector
