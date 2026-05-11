extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		var parent = self.get_parent()
		if parent:
			var tween = create_tween()
			tween.tween_property(parent, "modulate:a", 0.1, 0.3)
			

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		var parent = self.get_parent()
		if parent:
			var tween = create_tween()
			tween.tween_property(parent, "modulate:a", 1.0, 0.3)
