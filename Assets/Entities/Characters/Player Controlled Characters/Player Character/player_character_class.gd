extends Character
class_name PlayerCharacter

func shoot():
	var facing_direction = -pivot_x.global_transform.basis.z.normalized()
	var bullet_spawner = self.bullet_spawner
	var impulse_vector = facing_direction * bullet_spawner.get_bullet_speed()
	bullet_spawner.shoot(bullet_spawner.global_transform.origin, impulse_vector)
