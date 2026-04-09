extends Area2D
class_name SawBlade

@export var move_distance: float = 200.0
@export var move_speed: float = 2.0
@export var rotation_speed: float = 5.0

var _start_position: Vector2 = Vector2.ZERO
var _tween: Tween


func _ready() -> void:
	_start_position = position
	_start_tween()


func _start_tween() -> void:
	_tween = create_tween().set_loops()
	_tween.tween_property(self, "position:x", _start_position.x + move_distance, move_speed)
	_tween.tween_property(self, "position:x", _start_position.x, move_speed)


func _process(delta: float) -> void:
	rotation += rotation_speed * delta
