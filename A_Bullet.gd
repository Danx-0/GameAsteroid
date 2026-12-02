@abstract class_name ABullet extends RigidBody2D

@export_subgroup("Bullet Base")
@export_range(0,5) var life_time : float = 1.5
@export_range(500, 1000, 10) var speed : float = 650

var _audio_player : AudioStreamPlayer2D

func _init() -> void:
	body_entered.connect(handle_asteroid_damage)
	
	pass

#func _ready() -> void:
#	for child in get_children() :
#		if child is AudioStreamPlayer2D:
#			_audio_player.play(1)
#pass


@abstract func on_physics_process(delta:float) -> void
func _physics_process(delta: float) -> void:
	life_time -= delta 
	if life_time <= 0 : queue_free()
	on_physics_process(delta)
	pass
@abstract func on_asteroid_collision(asteroid : A_Asteroid)
func handle_asteroid_damage(other : RigidBody2D) -> void:
	if !(other is A_Asteroid): return 
	(other as A_Asteroid).take_dmg()
	on_asteroid_collision(other as A_Asteroid)
	pass

func shoot(dir : Vector2) -> void:
	linear_velocity = dir.normalized() * speed
	pass
