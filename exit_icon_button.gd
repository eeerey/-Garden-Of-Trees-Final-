extends TextureButton

func _pressed():
	# Pastikan path file ini sama persis dengan nama file menu kamu
	get_tree().change_scene_to_file("res://main_menu.tscn")
