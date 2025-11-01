extends Node3D
class_name DataRecorder

@export_enum("Array", "Dictionary") var data_type: int = 1

var array_data = []
var dict_data = {}


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func add_data(data, key = null):

	if data_type == 0:
		array_data.append(data)
	else:
		dict_data[key] = data

func get_data():
	if data_type == 0:
		return array_data
	else:
		return dict_data
