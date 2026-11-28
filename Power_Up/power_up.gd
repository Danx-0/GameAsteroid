@abstract class_name APowerUp extends Area2D 
@export var margin : float = 50 # para que no aparezca pegado al borde
signal on_grab(ship : Ship)
var grabbed : bool = false # para que no se active 2 veces con el mismo choque

func _init() -> void:
	##on_grab = _on_grab
	body_entered.connect(handle_grab)
	init()
	pass 

func _ready() -> void:
	# aparece en una posición aleatoria de la arena y se queda quieto
	var arena := get_viewport_rect().size
	global_position = Vector2(
		randf_range(margin, arena.x - margin),
		randf_range(margin, arena.y - margin)
	)
	pass

@abstract func init() -> void

func handle_grab(other : Node2D) -> void :
	if !(other is Ship) : return
	if grabbed : return
	grabbed = true
	#print_debug("AAAAA")
	activate()
	on_grab.emit(other as Ship)
	GameManager.me.remove_child.call_deferred(self) # deferred porque estamos dentro de una colisión
	pass

@abstract func activate() -> void
