extends Control

func _on_sounds_pressed():
	SceneTransition.load_scene("res://scenes/vol.tscn")
	#get_tree().change_scene_to_file("res://scenes/vol.tscn")

func _on_back_pressed():
	SceneTransition.load_scene("res://scenes/start_menu.tscn")
	#get_tree().change_scene_to_file("res://scenes/start_menu.tscn")

