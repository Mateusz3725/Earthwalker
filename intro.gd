extends CanvasLayer

func _ready() -> void:
	$AnimationPlayer.play("Intro")

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	get_tree().change_scene_to_file("res://menu.tscn")
