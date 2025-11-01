extends ObjectManager

func _ready():
	pass

func _physics_process(delta: float) -> void:
	check_for_recorded_shots()
