extends Area2D

# Levels in order
var levels = [
	"res://scenes/level1.tscn",
	"res://scenes/level2.tscn",
	"res://scenes/level3.tscn"
]

# Start at level 0 (level1)
var current_level_index := 0


func _on_body_entered(body):
	if body.name == "CharacterBody2D":
		current_level_index += 1
		if current_level_index < levels.size():
			get_tree().change_scene_to_file(levels[current_level_index])
