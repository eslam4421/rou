extends Sprite2D

# List of levels in order
var levels = [
	"res://The_End.tscn"
]

# Track current level index
var current_level_index := 0


func _on_body_entered(body):
	if body.name == "treasure":
		current_level_index += 1
		if current_level_index < levels.size():
			get_tree().change_scene_to_file(levels[current_level_index])
		else:
			get_tree().change_scene_to_file("res://The_End.tscn")
pass
