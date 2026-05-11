extends CanvasLayer

const HEART_SIZE: int = 1
const HEART_FULL = preload("res://Hearts/Heart.png")
const HEART_EMPTY = preload("res://Hearts/Empty_heart.png")

@onready var hearts_container: HBoxContainer = $Hearts
@onready var score_label: Label = $Score/ScoreLabel

func _update_points(current_points) -> void:
	score_label.text = "Score: " + str(current_points)

func _update_health(new_health: int) -> void:
	var hearts = hearts_container.get_children()
	var max_hearts = len(hearts)
	var full = int(new_health / HEART_SIZE)
	var empty = max_hearts - full
	
	for i in full:
		hearts[i].texture = HEART_FULL
		
	for i in empty:
		hearts[len(hearts) - 1 - i].texture = HEART_EMPTY
