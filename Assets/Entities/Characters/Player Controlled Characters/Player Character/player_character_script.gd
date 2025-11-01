extends PlayerCharacter

@export var bullet_spawner: Node3D
var object_manager: ObjectManager

func _ready():
	bullet_spawner.object_manager = object_manager


	
	
func _physics_process(delta: float):
	character_physics_process(delta)



	
	
	
	
	
