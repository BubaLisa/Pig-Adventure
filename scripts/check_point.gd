extends Area2D

signal last_check_point(location)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("entered")
		last_check_point.emit(self.global_position)
