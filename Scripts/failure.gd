extends Control

@onready var label = $Label

var full_text := "You have failed to bring me every sacred orb...\n\nYou are not worthy of a wish."

var current_text := ""
var char_index := 0

func _ready():
	label.text = ""
	type_text()

func type_text():
	while char_index < full_text.length():
		current_text += full_text[char_index]
		label.text = current_text
		char_index += 1
		
		await get_tree().create_timer(0.03).timeout
