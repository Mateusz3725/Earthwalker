extends Node2D

@onready var ground_1: Sprite2D = $ground_1
@onready var ground_2: Sprite2D = $ground_2

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var distance_label: Label = $CanvasLayer/DistanceLabel
@onready var remained_label: Label = $CanvasLayer/RemainedLabel
@onready var comment_label: Label = $CommentLabel

var clouds_scene: PackedScene = preload("res://clouds.tscn")

var ground_width

const EQUATOR_M: int = 40075000
const PIXELS_PER_METER = 100.0
const SPEED = 1.5

var speed = SPEED * PIXELS_PER_METER

var comments : Array = []

var dist_txt = ""
var rem_txt = ""

func _ready() -> void:
	comment_label.visible = false
	
	var current_lang = TranslationServer.get_locale().left(2)
	load_comments(current_lang)
	
	dist_txt = "Dystans: " if current_lang == "pl" else "Distance: "
	rem_txt = "Pozostało: " if current_lang == "pl" else "Remaining: "
	
	ground_width = ground_1.texture.get_width()
	ground_1.position.x = 0
	ground_2.position.x = ground_width


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	distance_label.text = dist_txt + str(round(Global.distance)) + " m"
	remained_label.text = rem_txt + str(round(EQUATOR_M - Global.distance)) + " m"
	
	if Global.distance < EQUATOR_M:
		if Input.is_action_pressed("GO"):
			move_ground(delta)
			animated_sprite_2d.play("walk")
		else:
			animated_sprite_2d.play("idle")
	else:
		Global.distance = EQUATOR_M
		animated_sprite_2d.play("idle")
		check_comments()

func move_ground(delta):
	var movement = speed * delta
	Global.distance += movement / PIXELS_PER_METER
	ground_1.position.x -= speed * delta
	ground_2.position.x -= speed * delta
	
	check_comments()
	
	if ground_1.position.x <= -ground_width:
		ground_1.position.x = ground_2.position.x + ground_width
	
	if ground_2.position.x <= -ground_width:
		ground_2.position.x = ground_1.position.x + ground_width

func load_comments(lang: String):
	var file_path = "res://Comments/comments_" + lang + ".json"
	
	if not FileAccess.file_exists(file_path):
		file_path = "res://Comments/comments_en.json"
	
	var file = FileAccess.open(file_path, FileAccess.READ)
	
	if file:
		var content = file.get_as_text()
		file.close()
		
		var parsed_data = JSON.parse_string(content)
		if parsed_data is Array:
			comments = parsed_data

func check_comments():
	if Global.next_comments < comments.size():
		var current_comment = comments[Global.next_comments]
		
		if Global.distance >= current_comment["m"]:
			comment_label.visible = true
			show_comment(current_comment["text"])
			Global.next_comments += 1

func show_comment(txt: String):
	comment_label.text = txt
	await get_tree().create_timer(7.0).timeout
	if comment_label.text == txt:
		comment_label.text = ""
		comment_label.visible = false


func _on_clouds_timer_timeout() -> void:
	var clouds = clouds_scene.instantiate() as Node2D
	var pos_marker = $CloudsPoints.get_children().pick_random() as Marker2D
	clouds.position = pos_marker.position
	add_child(clouds)


func _on_button_pressed() -> void:
	Global.save_game()
	get_tree().change_scene_to_file("res://menu.tscn")
