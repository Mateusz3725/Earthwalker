extends Node

var distance: float = 0.0
var next_comments: int = 0

func save_game():
	var data = {
		"distance": distance,
		"next_comments": next_comments
	}
	var file = FileAccess.open("user://save_distance.json", FileAccess.WRITE)
	file.store_string(JSON.stringify(data))

func load_game():
	if not FileAccess.file_exists("user://save_distance.json"):
		return
	
	var file = FileAccess.open("user://save_distance.json", FileAccess.READ) 
	var text = file.get_as_text()
	var data = JSON.parse_string(text)
	
	if data == null:
		return
	
	distance = data.get("distance", 0)
	next_comments = data.get("next_comments", 0)
