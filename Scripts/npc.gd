extends Area2D

@onready var label = $Label

func _ready():
	label.visible = false

func _on_body_entered(body):
	if body.name == "Player":

		label.visible = true

		if GameManager.orbs_collected == 0:
			label.text = "You cannot face the dragon empty-handed..."

		elif GameManager.orbs_collected < GameManager.total_orbs:
			label.text = "You still have sacred orbs left to collect."

		else:
			label.text = "You may now be worthy of the dragon."

func _on_body_exited(body):
	if body.name == "Player":
		label.visible = false
