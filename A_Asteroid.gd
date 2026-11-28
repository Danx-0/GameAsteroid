@abstract class_name A_Asteroid extends RigidBody2D
@export_range(0,500) var reward : int = 10 
@export var power_ups : Array[PackedScene]
@export_range(0.0, 1.0) var drop_chance : float = 0.3
@export_range(20, 300) var min_speed : float = 60
@export_range(20, 300) var max_speed : float = 150

#var on_dmg_tkn_signal : Signal

func _ready() -> void:
	body_entered.connect(damage_ship)
	add_to_group("Enemies")
	
	gravity_scale = 0
	linear_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	linear_damp = 0
	angular_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	angular_damp = 0
	var dir = Vector2.RIGHT.rotated(randf() * TAU)
	linear_velocity = dir * randf_range(min_speed, max_speed)
	angular_velocity = randf_range(-1, 1)
	pass

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	var screen_size := get_viewport_rect().size
	var t := state.transform
	t.origin.x = wrapf(t.origin.x, 0, screen_size.x)
	t.origin.y = wrapf(t.origin.y, 0, screen_size.y)
	state.transform = t
	pass

func damage_ship(other : Node) -> void:
	if !(other is Ship): return
	(other as Ship). _take_dmg()
	pass

	
func take_dmg() -> void:
	Game_Manager.score += reward
	on_dmg_tkn()
	#on_dmg_tkn_signal.emit()
	pass
	
	
@abstract func  on_dmg_tkn() -> void

func destroy() -> void:
	try_spawn_power_up()
	queue_free()
	pass

func try_spawn_power_up() -> void:
	if power_ups.is_empty() or randf() > drop_chance: return
	var p = power_ups.pick_random().instantiate()
	GameManager.me.add_child.call_deferred(p)
	pass
