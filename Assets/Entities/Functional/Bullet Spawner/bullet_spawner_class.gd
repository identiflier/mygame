extends Node3D
class_name BulletSpawner

var object_manager: ObjectManager
@export var bullet_scene: Resource
@export var bullet_speed: float
@export var pivot_y: Node3D


func shoot(location: Vector3, velocity: Vector3):
	var new_bullet: RigidBody3D = bullet_scene.instantiate()
	object_manager.send_bullet(pivot_y.get_parent(), new_bullet, location, velocity)

func get_bullet_speed():
	return bullet_speed
	
	
	
