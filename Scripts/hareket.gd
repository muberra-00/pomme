extends AnimatableBody2D

@export var mesafe : Vector2 = Vector2(200, 0)  # x: sağa, y: aşağı (eksi: yukarı)
@export var sure : float = 2.0                  # gidiş süresi (saniye)
@export var tersten_basla : bool = false        # yolun öbür ucundan başlasın

func _ready():
	var bas = position
	var son = position + mesafe
	if tersten_basla:
		bas = position + mesafe
		son = position
	var tween = create_tween().set_loops()
	tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_trans(Tween.TRANS_SINE)
	tween.tween_property(self, "position", son, sure).from(bas)
	tween.tween_property(self, "position", bas, sure).from(son)
