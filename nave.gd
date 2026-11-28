class_name Ship extends RigidBody2D

@export_range(1, 5) var hitPoints = 3
#Capas de colisión: 1 =nave, 2 =bala, 3 =asteroide
#Máscaras: con q capas choca cada objeto (nave -> 3, asteroide -> 1 y 2)
@export_range(200,800, 5) var speed : float = 600 # Velocidad de movimiento de la nave

@export_category("Shooting")#Escena de la bala que se va a crear al disparar 

@export var bullet: PackedScene #@export es como el serializefield de unity
@export var pivot: Node2D

var initPos = Vector2.ZERO
var iFrames = 0
var max_hit_points = 3 # máximo de vidas que puede tener la nave
# start
func _ready() -> void:
	initPos = global_position
	pass 

#Update
func _process(_delta: float) -> void:
	pass
	#fixed update
func _physics_process(_delta: float) -> void:
	
	if iFrames > 0:
		contact_monitor = false
		iFrames -= 1
		pass
	
	if Input.is_action_just_pressed("Shoot"):
		_shoot()
	var direction: Vector2 = Input.get_vector("Left","Right","Up","Down").normalized() #var le da direccion para darle una direccion
	linear_velocity = direction * speed
	pass
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	var screen_size := get_viewport_rect().size
	#Posición actual de la nave según la física
	var t := state.transform
	t.origin.x = wrapf(t.origin.x, 0, screen_size.x)	# wrapf=si se sale por un lado, aparece por el contrario
	t.origin.y = wrapf(t.origin.y, 0, screen_size.y)
	var mouse_dir := get_global_mouse_position() - t.origin
	t = Transform2D(mouse_dir.angle() + PI / 2, t.origin)
	#Le regresa la nueva posición a la física
	state.transform = t
	state.angular_velocity = 0

func _take_dmg() -> void:
	if hitPoints <= 0 : return
	if iFrames > 0 : return #para que el codigo funcione bien, en ves de que me quite dos vidas con un solo choque, me quitara 1 por un choque 
	#antes me quitaba dos vidas por choque sin if de arriba :b
	hitPoints-=1
	Game_Manager.lives =hitPoints

	#si ya no hay vidas, valio la nave
	if hitPoints <= 0:
		#print_debug("Ship Destroyed")
		#print("GAME OVER!:b")
		get_tree().paused = true 
		queue_free()
		return

	teleport(initPos)
	linear_velocity = Vector2.ZERO
	iFrames = 10
	pass
	

	#si ya no hay vidas, se destruye la nave
	if hitPoints <= 0:
		queue_free()
		#print_debug("Ship Destroyed")
		#print("GAME OVER!:b")
		get_tree().paused = true 

	pass

# suma vidas sin pasarse del máximo
func heal(amount : int) -> void:
	hitPoints = min(hitPoints + amount, max_hit_points)
	Game_Manager.lives = hitPoints # actualiza la UI
	pass
	
func _shoot() -> void:
	var bulletobjt = (bullet.instantiate()) 
	get_parent().add_child(bulletobjt)
	bulletobjt.global_position = pivot.global_position
	var dir := (get_global_mouse_position() - pivot.global_position).normalized()
	bulletobjt.rotation = dir.angle() + PI / 2
	bulletobjt.linear_velocity = dir * 1000
	pass
	
func teleport(pos : Vector2) -> void:
	PhysicsServer2D.body_set_state(
		get_rid(),
		PhysicsServer2D.BODY_STATE_TRANSFORM,
		Transform2D.IDENTITY.translated(pos)
	)
	pass
