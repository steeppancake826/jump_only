extends Area2D
class_name Goal

var _tween: Tween


func _ready() -> void:
	_tween = create_tween().set_loops()
	_tween.tween_property(self, "modulate:a", 0.5, 0.8)
	_tween.tween_property(self, "modulate:a", 1.0, 0.8)
