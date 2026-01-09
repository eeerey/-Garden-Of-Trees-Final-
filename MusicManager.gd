extends Node

var music_player = AudioStreamPlayer.new()

func _ready():
	add_child(music_player)
	music_player.stream = preload("res://asset/WhatsApp Audio 2026-01-09 at 02.36.03.mp3")
	music_player.play()
