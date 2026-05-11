extends Node

func save_game():
	var file = FileAccess.open("user://save.dat", FileAccess.WRITE)
	file.store_var(GameManager.orbs_collected)
	file.store_var(GameManager.lives)

func load_game():
	if FileAccess.file_exists("user://save.dat"):
		var file = FileAccess.open("user://save.dat", FileAccess.READ)
		GameManager.orbs_collected = file.get_var()
		GameManager.lives = file.get_var()
