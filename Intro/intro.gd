extends Control

const SONRAKI_SAHNE = "res://Scenes/Levels/Level_01.tscn"  # intro bitince açılacak bölüm
const YAZI_TIPI = preload("res://Assets/Fonts/Nunito-Bold.ttf")
const YESIL = Color("365b45")
const KREM = Color("fff6dc")

@export var kareler : Array[Texture2D] = []
@export_multiline var yazilar : Array[String] = []  # alt yazılar (boş kalabilir)

@onready var kare : TextureRect = $Kare

var sira = 0
var bitti = false
var tween : Tween
var sol_ok : Button
var sag_ok : Button
var alt_yazi : Label

func _ready():
	sol_ok = ok_yap("<", 0.0, 40)
	sag_ok = ok_yap(">", 1.0, -104)
	sol_ok.pressed.connect(onceki)
	sag_ok.pressed.connect(sonraki)
	alt_yazi_yap()
	atla_yap()
	if not yazilar.is_empty():
		kare.offset_bottom = -124  # yazıya yer aç, çizimi kapatmasın
	goster()

func _input(event):
	if event.is_action_pressed("ui_cancel"):  # Esc: introyu atla
		bitir()
	elif event.is_action_pressed("ui_right") or event.is_action_pressed("ui_accept"):
		sonraki()
	elif event.is_action_pressed("ui_left"):
		onceki()

func sonraki():
	if sira + 1 >= kareler.size():
		bitir()
		return
	sira += 1
	goster()

func onceki():
	if sira > 0:
		sira -= 1
		goster()

func goster():
	if kareler.is_empty():
		bitir()
		return
	sol_ok.visible = sira > 0  # ilk karede geri oku yok
	kare.texture = kareler[sira]
	alt_yazi.text = yazilar[sira] if sira < yazilar.size() else ""
	alt_yazi.visible = alt_yazi.text != ""
	if tween:
		tween.kill()
	kare.modulate.a = 0.0
	tween = create_tween()
	tween.tween_property(kare, "modulate:a", 1.0, 0.4)

func bitir():
	if bitti:
		return
	bitti = true
	get_tree().change_scene_to_file.call_deferred(SONRAKI_SAHNE)

# --- Görünüm ---
func ok_yap(yazi : String, kenar : float, uzaklik : float) -> Button:
	var ok = Button.new()
	ok.text = yazi
	ok.focus_mode = Control.FOCUS_NONE
	for durum in ["normal", "hover", "pressed"]:
		ok.add_theme_stylebox_override(durum, zemin_yap(32))
	for renk in ["font_color", "font_hover_color", "font_pressed_color", "font_hover_pressed_color"]:
		ok.add_theme_color_override(renk, YESIL)
	ok.add_theme_font_override("font", YAZI_TIPI)
	ok.add_theme_font_size_override("font_size", 36)
	add_child(ok)
	ok.anchor_left = kenar
	ok.anchor_right = kenar
	ok.anchor_top = 0.5
	ok.anchor_bottom = 0.5
	ok.offset_left = uzaklik
	ok.offset_right = uzaklik + 64
	ok.offset_top = -32
	ok.offset_bottom = 32
	return ok

func alt_yazi_yap():
	alt_yazi = Label.new()
	alt_yazi.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	alt_yazi.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	alt_yazi.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	alt_yazi.add_theme_font_override("font", YAZI_TIPI)
	alt_yazi.add_theme_font_size_override("font_size", 26)
	alt_yazi.add_theme_color_override("font_color", YESIL)
	alt_yazi.add_theme_stylebox_override("normal", zemin_yap(18))
	add_child(alt_yazi)
	alt_yazi.anchor_left = 0.5
	alt_yazi.anchor_right = 0.5
	alt_yazi.anchor_top = 1.0
	alt_yazi.anchor_bottom = 1.0
	alt_yazi.offset_left = -400
	alt_yazi.offset_right = 400
	alt_yazi.offset_top = -110
	alt_yazi.offset_bottom = -24


func atla_yap():
	var atla = ok_yap("İntroyu Atla", 1.0, -190)
	atla.add_theme_font_size_override("font_size", 20)
	atla.pressed.connect(bitir)
	atla.anchor_top = 1.0
	atla.anchor_bottom = 1.0
	atla.offset_right = -20
	atla.offset_top = -68
	atla.offset_bottom = -20

func zemin_yap(kose : int) -> StyleBoxFlat:
	var zemin = StyleBoxFlat.new()
	zemin.bg_color = KREM
	zemin.set_corner_radius_all(kose)
	zemin.set_border_width_all(3)
	zemin.border_color = YESIL
	return zemin
