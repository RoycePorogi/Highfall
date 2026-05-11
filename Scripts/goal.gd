extends Area2D


func _on_body_entered(body):
	if body.name == "Player":
		if GameManager.has_all_orbs():
			get_tree().change_scene_to_file("res://Cutscenes/success.tscn")
		else:
			get_tree().change_scene_to_file("res://Cutscenes/failure.tscn")
