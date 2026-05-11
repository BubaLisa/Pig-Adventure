extends Area2D

var value = 1
@onready var game_manager: Node = %GameManager
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

func _on_body_entered(body: Node2D) -> void:
	game_manager.add_points(value)
	anim.play("collected")
	await anim.animation_finished
	queue_free()
