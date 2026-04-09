extends CharacterBody2D
class_name Player

const GRAVITY: float = 980.0
const JUMP_VELOCITY_MIN: float = -300.0
const JUMP_VELOCITY_MAX: float = -450.0
const HORIZONTAL_JUMP_SPEED: float = 250.0
const FALL_MARGIN: float = 200.0
const JUMP_HOLD_TIME: float = 0.15

var _spawn_position: Vector2 = Vector2.ZERO
var _is_dead: bool = false
var _death_y: float = 800.0
var _jump_held_left: bool = false
var _jump_held_right: bool = false
var _jump_hold_timer: float = 0.0


func _ready() -> void:
	_spawn_position = global_position
	_death_y = _spawn_position.y + FALL_MARGIN


func _physics_process(delta: float) -> void:
	if _is_dead:
		return

	velocity.y += GRAVITY * delta

	# Infinite air jumping: no is_on_floor() check
	if Input.is_action_just_pressed("jump_left"):
		velocity.y = JUMP_VELOCITY_MIN
		velocity.x = -HORIZONTAL_JUMP_SPEED
		_jump_held_left = true
		_jump_held_right = false
		_jump_hold_timer = 0.0
	elif Input.is_action_just_pressed("jump_right"):
		velocity.y = JUMP_VELOCITY_MIN
		velocity.x = HORIZONTAL_JUMP_SPEED
		_jump_held_left = false
		_jump_held_right = true
		_jump_hold_timer = 0.0

	# Variable jump height: holding the button gives more lift
	if _jump_held_left or _jump_held_right:
		_jump_hold_timer += delta
		if _jump_hold_timer < JUMP_HOLD_TIME:
			var t: float = _jump_hold_timer / JUMP_HOLD_TIME
			velocity.y = lerpf(JUMP_VELOCITY_MIN, JUMP_VELOCITY_MAX, t)

	if _jump_held_left and Input.is_action_just_released("jump_left"):
		_jump_held_left = false
	if _jump_held_right and Input.is_action_just_released("jump_right"):
		_jump_held_right = false

	# Stop horizontal movement when landing
	if is_on_floor():
		velocity.x = 0.0

	if Input.is_action_just_pressed("restart"):
		GameManager.restart_level()

	move_and_slide()

	# Death zone: falling below spawn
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
	_jump_held_left = false
	_jump_held_right = false
	global_position = _spawn_position


func _on_hazard_entered(_area: Area2D) -> void:
	die()


func _on_goal_entered(_area: Area2D) -> void:
	GameManager.next_level()
