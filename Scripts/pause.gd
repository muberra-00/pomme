extends CanvasLayer

const ANA_MENU = "res://Scenes/main_menu.tscn"
const TABELA = preload("res://Assets/Spritesheet/butonlar-bacground.png")
const YAZI_TIPI = preload("res://Assets/Fonts/Nunito-Bold.ttf")
const YESIL = Color("365b45")

var durdur_tusu : Button
var perde : ColorRect
var devam_tusu : Button

func _ready():
	layer = 50
	process_mode = Node.PROCESS_MODE_ALWAYS  # oyun dururken de çalışsın

	
	var krem = StyleBoxFlat.new()
	krem.bg_color = Color("fff6dc")
	krem.set_corner_radius_all(14)
	durdur_tusu = tus_yap("II", Vector2(56, 56), krem, 26)
	durdur_tusu.focus_mode = Control.FOCUS_NONE
	durdur_tusu.pressed.connect(durdur)
	add_child(durdur_tusu)
	durdur_tusu.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	durdur_tusu.offset_left = -76
	durdur_tusu.offset_right = -20
	durdur_tusu.offset_top = 20
	durdur_tusu.offset_bottom = 76

	
	perde = ColorRect.new()
	perde.color = Color(0.1, 0.2, 0.15, 0.55)
	add_child(perde)
	perde.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var orta = CenterContainer.new()
	perde.add_child(orta)
	orta.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var kutu = VBoxContainer.new()
	kutu.add_theme_constant_override("separation", 20)
	orta.add_child(kutu)

	var baslik = Label.new()
	baslik.text = "Oyun Durdu"
	baslik.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	yazi_ayarla(baslik, 56)
	kutu.add_child(baslik)

	var tabela = StyleBoxTexture.new()
	tabela.texture = TABELA
	tabela.content_margin_left = 40
	devam_tusu = tus_yap("Devam Et", Vector2(320, 70), tabela, 32)
	devam_tusu.pressed.connect(devam_et)
	kutu.add_child(devam_tusu)
	var menu_tusu = tus_yap("Ana Menü", Vector2(320, 70), tabela, 32)
	menu_tusu.pressed.connect(menuye_don)
	kutu.add_child(menu_tusu)

	perde.hide()

func _process(_delta):
	durdur_tusu.visible = bolumde_mi() and not perde.visible

func _input(event):
	if event.is_action_pressed("ui_cancel"):  # Esc
		if perde.visible:
			devam_et()
		elif bolumde_mi():
			durdur()


func bolumde_mi() -> bool:
	var sahne = get_tree().current_scene
	if sahne == null or not sahne.scene_file_path.begins_with("res://Scenes/Levels/"):
		return false
	for dugum in get_tree().root.get_children():
		if dugum.has_method("play_video"):
			return false
	return true

func durdur():
	get_tree().paused = true
	perde.show()
	devam_tusu.grab_focus()

func devam_et():
	perde.hide()
	get_tree().paused = false

func menuye_don():
	devam_et()
	SceneTransition.load_scene(load(ANA_MENU))

# --- Görünüm ---
func tus_yap(yazi : String, boyut : Vector2, zemin : StyleBox, punto : int) -> Button:
	var tus = Button.new()
	tus.text = yazi
	tus.custom_minimum_size = boyut
	for durum in ["normal", "hover", "pressed"]:
		tus.add_theme_stylebox_override(durum, zemin)
	tus.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	for renk in ["font_hover_color", "font_pressed_color", "font_hover_pressed_color", "font_focus_color"]:
		tus.add_theme_color_override(renk, YESIL)
	yazi_ayarla(tus, punto)
	return tus

func yazi_ayarla(dugum : Control, punto : int):
	dugum.add_theme_font_override("font", YAZI_TIPI)
	dugum.add_theme_font_size_override("font_size", punto)
	dugum.add_theme_color_override("font_color", YESIL)
	dugum.add_theme_color_override("font_outline_color", Color.WHITE)
	dugum.add_theme_constant_override("outline_size", 8)
