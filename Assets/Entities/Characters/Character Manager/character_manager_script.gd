extends Node3D

@export var global_system_manager: Node3D
@export var player_controlled_characters: Node3D

@onready var frame_counter: FrameCounter = global_system_manager.frame_counter
@onready var time_loop_manager: TimeLoopManager = global_system_manager.time_loop_manager


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	pass
