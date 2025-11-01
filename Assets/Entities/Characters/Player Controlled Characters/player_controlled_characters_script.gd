extends Node3D

@export var global_system_manager: Node3D
@export var player_controlled_characters_count: int = 1

@onready var frame_counter: FrameCounter = global_system_manager.frame_counter
@onready var time_loop_manager: TimeLoopManager = global_system_manager.time_loop_manager
@onready var object_manager: ObjectManager = global_system_manager.object_manager
@export var character_scene = preload("res://Assets/Entities/Characters/Player Controlled Characters/Player Character/player_character.tscn")


var children = []
var received_inputs = []
var character_switching_inputs = []
var currently_controlled_character: CharacterBody3D
var to_send = []

func _ready() -> void:

	instantiate_characters()
	children = get_children()
	currently_controlled_character = children[0]
	currently_controlled_character.look_pointer.hide()

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	while received_inputs.size() > 0:
		if received_inputs[0] is InputEventKey:
			if received_inputs[0].is_action_pressed("1"):
				switch_character(false, false)
			elif received_inputs[0].is_action_pressed("2"):
				switch_character(true, false)
			elif received_inputs[0].is_action_pressed("3"):
				switch_character(true, true)
		to_send.append(received_inputs[0])
		received_inputs.remove_at(0)
	


	for item in to_send:
		#check what kind of input has been recieved and take appropriate action
		#----------
		if item is Dictionary:
			if item.has("move vector"):
				pass
				#push_move_vector_to_pcc(item["move vector"])
				
			elif item.has("mouse motion"):
				item = process_mouse_input(item["mouse motion"])
				push_mouse_movement_to_ccc(item)
		
		#----------
	
	to_send = []

func switch_character(do_switch: bool, next_or_previous: bool):
	var index = children.find(currently_controlled_character)
	
	# next = true
	# previous = false
	if do_switch and next_or_previous:
		index += 1
	elif do_switch and not next_or_previous:
		index -= 1
	
	#ensure index is in range
	if index < 0:
		index += player_controlled_characters_count
	elif index > player_controlled_characters_count - 1:
		index -= player_controlled_characters_count
	
	currently_controlled_character.cam.current = false
	currently_controlled_character.look_pointer.show()
	currently_controlled_character = children[index]
	currently_controlled_character.cam.current = true
	currently_controlled_character.look_pointer.hide()

	

func instantiate_characters():
	var child_count = 0
	

	
	while child_count < player_controlled_characters_count:
		#get position offset amount
		var offset = child_count * 10
		
		var new_character = character_scene.instantiate()
		new_character.global_system_manager = global_system_manager
		new_character.object_manager = object_manager
		new_character.position = Vector3(offset, 0, 0)
		add_child(new_character)
		child_count += 1
		

func get_currently_controlled_character():
	return currently_controlled_character

func send_inputs(inputs: Array):
	for input in inputs:
		received_inputs.append(input)

func clear_recieved_inputs():
	received_inputs = []

func process_mouse_input(event: InputEventMouseMotion):
	var y_val = -event.relative.x * 0.001
	var x_val = -event.relative.y * 0.001
	var out = Vector2(x_val, y_val)
	return out

func push_click_to_ccc():
	currently_controlled_character.shoot()

func push_mouse_movement_to_ccc(input:Vector2):
	currently_controlled_character.send_mouse_movement(input)

func push_move_vector_to_ccc(vector: Vector2):
	currently_controlled_character.send_move_vector(vector)

func push_space_press_to_ccc():
	currently_controlled_character.send_space_press()
