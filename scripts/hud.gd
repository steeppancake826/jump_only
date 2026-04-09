extends CanvasLayer

@onready var _level_label: Label = $MarginContainer/HBoxContainer/LevelLabel
@onready var _death_label: Label = $MarginContainer/HBoxContainer/DeathLabel


func _process(_delta: float) -> void:
	_level_label.text = "Level: %d" % (GameManager.current_level_index + 1)
	_death_label.text = "Deaths: %d" % GameManager.death_count
