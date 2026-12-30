extends AnimatableBody2D

@onready var animation_player = $AnimationPlayer

func _ready():
	animation_player.play("platform_move_2")
