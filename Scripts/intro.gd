extends Control

@onready var label = $Label

var full_text := "You seek the dragon atop the mountain...\n\nLegends say the dragon grants one wish to those worthy enough to reach him.\n\nCollect every sacred orb to prove your worth."

var current_text := ""
var char_index := 0

func _ready():
	GameManager.reset()
	label.text = ""
	type_text()

func type_text():
	while char_index < full_text.length():
		current_text += full_text[char_index]
		label.text = current_text
		char_index += 1
		
		await get_tree().create_timer(0.03).timeout
	
	await get_tree().create_timer(2).timeout
	
	get_tree().change_scene_to_file("res://Levels/Level1.tscn")
