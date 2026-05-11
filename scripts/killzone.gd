extends Area2D

@onready var timer: Timer = $Timer
@export var Respawn_zone: bool
signal respawn

func _on_body_entered(body: Node2D, damage_amount: int=1) -> void:
	var parent = get_parent()
	
	if body.name == "Player":
		var delta_y = position.y - body.position.y
		print(delta_y)
		body.take_damage(damage_amount)
		if Respawn_zone:
			respawn.emit()
			
	if parent != null and parent.get("damage") != null:
		damage_amount = parent.damage




	#get_tree().reload_current_scene()
