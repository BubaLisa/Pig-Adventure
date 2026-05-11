extends CharacterBody2D

signal health_changed(new_health)

const SPEED = 150.0
const JUMP_VELOCITY = -300.0

var health: int = 3
var max_health: int
var is_hurt: bool = false
var last_step: Vector2
var can_move: bool = true

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var hud: CanvasLayer = $"../HUD"
@onready var timer: Timer = $Timer


func _ready() -> void:
	anim.play("Idle")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	var direction := Input.get_axis("move_left", "move_right")
	if can_move:
		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	if direction > 0:
		anim.flip_h = true
	elif direction < 0:
		anim.flip_h = false	
		
	if is_hurt:
		move_and_slide()
		return	
		
	if not is_on_floor():
		if velocity.y < 0:
			anim.play("Jump")
		else:
			anim.play("Fall")
	else:
		if direction:
			anim.play("Run")
			if direction == 1:
				anim.flip_h = true
			else:
				anim.flip_h = false
		else:
			anim.play("Idle")
			
	move_and_slide()
	
func take_damage(amount: int) -> void:
	if is_hurt:
		return
	health -= amount
	PlayerStats.health = health
	hud._update_health(health)
	
	is_hurt = true
	timer.start()
	Engine.time_scale = 0.5
	print(is_hurt)
	anim.play("Hit")
	await anim.animation_finished
	is_hurt = false
	print(is_hurt)
	die(PlayerStats.health)
	
func jump() -> void:
	velocity.y = JUMP_VELOCITY
	
func die(health) -> void:
	if health <= 0:
		Engine.time_scale = 1
		get_tree().reload_current_scene()


func _on_timer_timeout() -> void:
	Engine.time_scale = 1
