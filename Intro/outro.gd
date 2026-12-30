extends Control

const ANA_MENU = "res://Scenes/main_menu.tscn" 
const GECIS_SURESI = 0.4              


@export var kareler: Array[Texture2D] = []

@export var sureler: Array[float] = [1.5, 1.5, 2.5, 2.5, 2.5, 4.0]

@onready var kare: TextureRect = $Kare

var sira = -1
var tween: Tween
var bitti = false


func _ready():
	sonraki_kare()


func sonraki_kare():
	if bitti:
		return
	sira += 1
	if sira >= kareler.size():
		menuye_gec()
		return

	
	if tween:
		tween.kill()

	kare.texture = kareler[sira]
	kare.modulate.a = 0.0

	var sure = 2.0
	if sira < sureler.size():
		sure = sureler[sira]

	tween = create_tween()
	tween.tween_property(kare, "modulate:a", 1.0, GECIS_SURESI)  # belir
	tween.tween_interval(sure)                                   # bekle
	tween.tween_property(kare, "modulate:a", 0.0, GECIS_SURESI)  # kaybol
	tween.tween_callback(sonraki_kare)                           # sıradaki


func _input(event):
	if event.is_action_pressed("ui_cancel"):    
		menuye_gec()
	elif event.is_action_pressed("ui_accept"):  
		sonraki_kare()


func menuye_gec():
	if bitti:
		return
	bitti = true
	if tween:
		tween.kill()
	
	get_tree().change_scene_to_file.call_deferred(ANA_MENU)
