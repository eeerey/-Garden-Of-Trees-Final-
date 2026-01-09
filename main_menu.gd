extends Control

# Pastikan path ini sesuai dengan nama file world kamu
var game_scene_path = "res://final.tscn"

func _ready():
	# Pastikan menu opsi tertutup saat awal game dimulai
	$OptionMenu.visible = false

# Fungsi untuk tombol START
func _on_start_button_pressed():
	get_tree().change_scene_to_file(game_scene_path)

# Fungsi untuk tombol OPTION (Membuka panel pengaturan)
func _on_option_button_pressed():
	$OptionMenu.visible = true

# Fungsi untuk tombol EXIT
func _on_exit_button_pressed():
	get_tree().quit()

# Fungsi untuk tombol KEMBALI di dalam menu Option
func _on_kembali_button_pressed():
	$OptionMenu.visible = false

# --- FUNGSI TAMBAHAN UNTUK PENGATURAN ---

# Untuk mengatur volume musik
func _on_volume_slider_value_changed(value):
	# Mengatur volume Audio Bus 'Master'
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(value))

# Untuk Fullscreen atau Windowed
func _on_check_button_toggled(toggled_on):
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
