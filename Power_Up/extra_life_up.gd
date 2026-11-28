class_name ExtraLifePU extends APowerUp
@export var lives_to_add : int = 1 

func init() -> void:
	on_grab.connect(give_life) 
	pass

func activate() -> void:
	GameManager.delay_actions(queue_free, 0.1) 
	pass

func give_life(ship : Ship) -> void:
	ship.heal(lives_to_add) #para que no s pase de 3 vidas
	pass
