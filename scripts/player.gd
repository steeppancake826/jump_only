extends CharacterBody2D
class_name Player

const GRAVITY: float = 980.0
const JUMP_VELOCITY: float = -400.0
const HORIZONTAL_JUMP_SPEED: float = 250.0
const FALL_MARGIN: float = 300.0

var _spawn_position: Vector2 = Vector2.ZERO
var _is_dead: bool = false
var _death_y: float = 800.0


func _ready() -> void:
	_spawn_position = global_position
	_death_y = _spawn_position.y + FALL_MARGIN


func _physics_process(delta: float) -> void:
	if _is_dead:
		return

	velocity.y += GRAVITY * delta

	if is_on_floor():
		velocity.x = 0.0

		if Input.is_action_just_pressed("jump_left"):
			velocity.y = JUMP_VELOCITY
			velocity.x = -HORIZONTAL_JUMP_SPEED
		elif Input.is_action_just_pressed("jump_right"):
			velocity.y = JUMP_VELOCITY
			velocity.x = HORIZONTAL_JUMP_SPEED

	if Input.is_action_just_pressed("restart"):
		GameManager.restart_level()

	move_and_slide()

	if global_position.y > _death_y:
		die()


func die() -> void:
	if _is_dead:
		return
	_is_dead = true
	GameManager.add_death()
	var tween: Tween = create_tween()
	tween.tween_interval(0.3)
	tween.tween_callback(_respawn)


func _respawn() -> void:
	_is_dead = false
	velocity = Vector2.ZERO
	global_position = _spawn_position


func _on_hazard_entered(_area: Area2D) -> void:
	die()


func _on_goal_entered(_area: Area2D) -> void:
	GameManager.next_level()
