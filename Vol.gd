extends Control

func _on_sound_value_changed(value):
	AudioServer.set_bus_volume_db(0,value/5)

func _on_check_box_toggled(toggled_on):
	AudioServer.set_bus_mute(0,toggled_on)

func _on_back_pressed():
	SceneTransition.load_scene("res://scenes/options_menu.tscn")
	#get_tree().change_scene_to_file("res://scenes/options_menu.tscn")
