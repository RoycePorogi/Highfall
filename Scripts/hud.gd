extends CanvasLayer

@onready var lives_label = $Lives
@onready var orbs_label = $Orbs

func _process(delta):
	lives_label.text = "Lives: " + str(GameManager.lives)
	orbs_label.text = "Orbs: " + str(GameManager.orbs_collected)
