extends Control

func _on_start_pressed():
	SceneTransition.load_scene("res://scenes/game.tscn")
	#get_tree().change_scene_to_file(c)

func _on_options_pressed():
	SceneTransition.load_scene("res://scenes/options_menu.tscn")
	#et_tree().change_scene_to_file("res://scenes/options_menu.tscn")

func _on_quit_pressed():
	get_tree().quit()
