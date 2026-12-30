extends TileMapLayer

@export var mesafe : Vector2 = Vector2(0, -64)  
@export var bekleme : float = 1.0               
@export var sure : float = 0.25                 

func _ready():
	use_kinematic_bodies = true
	var bas = position
	var tween = create_tween().set_loops()
	tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_interval(bekleme)
	tween.tween_property(self, "position", bas + mesafe, sure)
	tween.tween_interval(bekleme)
	tween.tween_property(self, "position", bas, sure)
