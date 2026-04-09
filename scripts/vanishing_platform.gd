extends StaticBody2D
class_name VanishingPlatform

const VANISH_DELAY: float = 0.7
const RESPAWN_DELAY: float = 3.0

var _is_vanishing: bool = false
var _color_rect: ColorRect
var _collision_shape: CollisionShape2D
var _area: Area2D


func _ready() -> void:
	_color_rect = $ColorRect
	_collision_shape = $CollisionShape2D
	_area = $DetectArea


func _on_detect_area_body_entered(body: Node2D) -> void:
	if _is_vanishing:
		return
	if body is CharacterBody2D:
		_start_vanish()


func _start_vanish() -> void:
	_is_vanishing = true
	# Blink warning
	var tween: Tween = create_tween()
	tween.tween_property(_color_rect, "modulate:a", 0.3, 0.15)
	tween.tween_property(_color_rect, "modulate:a", 0.8, 0.15)
	tween.tween_property(_color_rect, "modulate:a", 0.3, 0.15)
	tween.tween_property(_color_rect, "modulate:a", 0.8, 0.15)
	tween.tween_callback(_vanish)


func _vanish() -> void:
	_collision_shape.set_deferred("disabled", true)
	_color_rect.visible = false
	# Respawn after delay
	var timer: SceneTreeTimer = get_tree().create_timer(RESPAWN_DELAY)
	timer.timeout.connect(_respawn)


func _respawn() -> void:
	_collision_shape.set_deferred("disabled", false)
	_color_rect.visible = true
	_color_rect.modulate.a = 1.0
	_is_vanishing = false
