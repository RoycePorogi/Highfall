extends Area2D


func _on_body_entered(body):
	if body.name == "Player":
		GameManager.collect_orb()
		$AudioStreamPlayer2D.play()

		# wait for sound to finish before deleting
		await $AudioStreamPlayer2D.finished
		queue_free()
