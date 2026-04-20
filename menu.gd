extends Node2D


func _on_start_pressed() -> void:
	Global.load_game()
	get_tree().change_scene_to_file("res://level_infinite.tscn")


func _on_new_game_pressed() -> void:
	#pass
	$Panel/Panel2/Label.text = "Are you sure?"
	$Panel/Panel2.visible = true
	#Global.distance = 0
	#Global.save_game()


func _on_no_pressed() -> void:
	$Panel/Panel2.visible = false


func _on_yes_pressed() -> void:
	$Panel/Panel2/Label.text = "Overall, I understand. The replayability turned out great for me :D"
	Global.distance = 0.0
	Global.next_comments = 0
	Global.save_game()
