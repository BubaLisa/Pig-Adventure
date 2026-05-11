extends Node

@onready var hud: CanvasLayer = $"../HUD"
@onready var player: CharacterBody2D = $"../Player"
@onready var check_points: Node2D = $"../CheckPoints"
@onready var bottom_killzone: Area2D = $"../BottomKillzone"



var score = 0
var last_location


func _ready() -> void:
	last_location = player.global_position
	if check_points:
		for c in check_points.get_children():
			c.last_check_point.connect(check_point_entered)
	if bottom_killzone:
		bottom_killzone.respawn.connect(respawn)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func add_points(value):
	score += value
	hud._update_points(score)

func check_point_entered(location):
	last_location = location

func respawn():
	if player.health > 0:
		player.position = last_location
