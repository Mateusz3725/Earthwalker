extends Node2D

var direction = Vector2.LEFT
var speed = 75

var clouds = [preload("res://Assets/Clouds/0001.png"),
preload("res://Assets/Clouds/0002.png"),
preload("res://Assets/Clouds/0003.png"),
preload("res://Assets/Clouds/0004.png"),
preload("res://Assets/Clouds/0005.png"),
preload("res://Assets/Clouds/0006.png")] 


func _ready() -> void:
	$Sprite2D.texture = clouds.pick_random()


func _process(delta: float) -> void:
	position += direction * speed * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
