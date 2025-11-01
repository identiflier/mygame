extends Node3D
class_name ObjectManager

@export var global_system_manager: Node3D
@export var time_loop_manager: TimeLoopManager
@export var frame_counter: FrameCounter
@export var bullet_scene: Resource
@export var player_controlled_characters: Node3D
@export var bullet_shadow: Resource

#there will need to be a way to delete shots recorded by characters whose actions
#are being re-recorded/overwritten

#"shot" class will be used in recorded_shots
#recorded_shots is for keeping track of shots made in recordings
var recorded_shots = []

#tracked bullets is for keeping track of currently instantiated bullets
var tracked_bullets = []


func send_bullet(shooter:Character, bullet_object: RigidBody3D, location: Vector3, velocity: Vector3):

	var new_shot: Shot = Shot.new()
	new_shot.shooter = shooter
	new_shot.bullet_object = bullet_object
	new_shot.location = location
	new_shot.velocity = velocity
	new_shot.frame_number = frame_counter.get_current_frame()
	recorded_shots.append(new_shot)
	
	
	tracked_bullets.append(bullet_object)
	bullet_object.transform.origin = location
	bullet_object.apply_impulse(velocity)
	add_child(bullet_object)

func clear_all_tracked_bullets():
	for bullet in tracked_bullets:
		bullet.free()
	tracked_bullets = []
	
	
func check_for_recorded_shots():
	#if a recorded shot needs to be fired
	#I will spawn the shot myself
	for shot in recorded_shots:
		if shot.frame_number == frame_counter.get_current_frame():
			if shot.shooter == player_controlled_characters.get_currently_controlled_character():
				recorded_shots.erase(shot)
			else:
				spawn_from_recorded_shot(shot)

func spawn_from_recorded_shot(shot: Shot):
	var new_bullet: RigidBody3D = bullet_scene.instantiate()

	tracked_bullets.append(new_bullet)
	new_bullet.transform.origin = shot.location
	new_bullet.apply_impulse(shot.velocity)
	add_child(new_bullet)
