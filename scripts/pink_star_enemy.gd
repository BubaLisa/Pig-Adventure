extends Node2D

const SPEED = 30

enum State { MOVE, STAY }

var direction: int = -1
var damage:int = 1
var health: int = 1
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_empty_space: RayCast2D = $RayCastEmptySpace

@export var state: State
#func platform_edge() -> void:
	#if !ray_cast_empty_space.is_colliding():
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if state == State.MOVE:
		if not ray_cast_empty_space.is_colliding():
			direction = -direction
			ray_cast_empty_space.position.x *= -1
		if ray_cast_right.is_colliding():
			direction = -1
			ray_cast_empty_space.position.x *= -1
		if ray_cast_left.is_colliding():
			direction = 1
			ray_cast_empty_space.position.x *= -1

		play_anim(direction)
		 	
		position.x += direction * SPEED * delta
	
func play_anim(dir):
	if dir == 	-1: # left
		anim.flip_h = false
	elif dir == 1: # right
		anim.flip_h = true


func _on_hit_box_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		health -= 1
		body.jump()
	if health == 0:
		queue_free()
		
	
