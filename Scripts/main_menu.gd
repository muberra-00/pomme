extends Control


@export var first_level : PackedScene

@onready var play_button = %PlayButton
@onready var quit_button = %QuitButton

func _ready():
	play_button.pressed.connect(_on_play_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	play_button.grab_focus() # Klavye/gamepad ile de seçilebilsin

	# Butonlar yukarıdan yumuşakça belirsin
	for b in [play_button, quit_button]:
		b.modulate.a = 0.0
		create_tween().tween_property(b, "modulate:a", 1.0, 0.6).set_delay(0.2)

# OYNA: geçiş efektiyle ilk level'e git
func _on_play_pressed():
	GameManager.score = 0
	SceneTransition.load_scene(first_level)

# KAPAT: oyunu kapat
func _on_quit_pressed():
	get_tree().quit()
