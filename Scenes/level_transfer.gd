extends Area2D

@export var next_level_path: String = "res://Levels/Level2.tscn"

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		get_tree().change_scene_to_file(next_level_path)
