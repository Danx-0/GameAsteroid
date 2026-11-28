extends Node2D
@export var asteroid_scenes : Array[PackedScene]
@export var spawn_interval : float = 3.0
@export var max_asteroids : int = 10

var timer : float = 0

func _process(delta: float) -> void:
	timer -= delta
	if timer > 0: return
	timer = spawn_interval
	if get_tree().get_nodes_in_group("Enemies").size() >= max_asteroids: return
	spawn_asteroid()
	pass

func spawn_asteroid() -> void:
	if asteroid_scenes.is_empty(): return
	var asteroid = asteroid_scenes.pick_random().instantiate()
	var arena := get_viewport_rect().size
	if randf() < 0.5:
		asteroid.position = Vector2(randf() * arena.x, 0)
	else:
		asteroid.position = Vector2(0, randf() * arena.y)
	get_parent().add_child(asteroid)
	pass
