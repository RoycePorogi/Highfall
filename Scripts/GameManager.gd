extends Node

var orbs_collected := 0
var total_orbs := 5

var lives := 3

func reset():
	orbs_collected = 0
	lives = 3

func collect_orb():
	orbs_collected += 1

func has_all_orbs():
	return orbs_collected >= total_orbs

func take_damage():
	lives -= 1
	if lives <= 0:
		get_tree().change_scene_to_file("res://Cutscenes/failure.tscn")
