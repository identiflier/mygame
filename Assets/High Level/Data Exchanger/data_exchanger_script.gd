extends Node3D

@onready var global_system_manager = $"../GlobalSystemManager"
@onready var input_handler = $"../InputHandler"
@onready var character_manager = $"../CharacterManager"



func _ready() -> void:
	pass



func _physics_process(delta: float) -> void:
	#get inputs from input handler
	var inputs = input_handler.get_recieved_inputs()
	#clear inputs from input handler once retrieved
	input_handler.clear_received_inputs()
	
	#sort inputs by their intended destinations
	var gsm_inputs = []
	var char_man_inputs = []
	
	var mouse_motion_absent = true
	var move_vector_dict = {"move vector" : Vector2.ZERO}
	
	for input in inputs:
		if input is InputEventMouseButton:
			gsm_inputs.append(input)
			
		elif input is InputEventKey:
			if input.is_action_pressed("escape"):
				gsm_inputs.append(input)
			
			
			elif Input.is_action_just_pressed("space"):
				char_man_inputs.append(input)

		elif input is InputEventMouseMotion:
			char_man_inputs.append({"mouse motion" : input})
			mouse_motion_absent = false
	
	char_man_inputs.append(move_vector_dict)
	
	
	#make new blank data object to represent null mouse movement input
	#----------
	if mouse_motion_absent:
		var new_event = InputEventMouseMotion.new()
		new_event.relative = Vector2.ZERO
		char_man_inputs.append({"mouse motion" : new_event})
	#----------
	

	
	

	
	
	#send inputs to their intended destinations
	global_system_manager.send_inputs(gsm_inputs)
	character_manager.send_inputs(char_man_inputs)
