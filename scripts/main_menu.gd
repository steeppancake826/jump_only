extends Control

@onready var _main_panel: CenterContainer = $CenterContainer
@onready var _level_select_panel: Control = $LevelSelectPanel
@onready var _grid: GridContainer = $LevelSelectPanel/VBoxContainer/ScrollContainer/GridContainer

var _level_buttons: Array[Button] = []


func _ready() -> void:
	_level_select_panel.visible = false
	_build_level_grid()


func _build_level_grid() -> void:
	for i: int in range(GameManager.TOTAL_LEVELS):
		var btn: Button = Button.new()
		btn.text = str(i + 1)
		btn.custom_minimum_size = Vector2(64, 48)
		btn.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		var level_idx: int = i
		btn.pressed.connect(_on_level_button_pressed.bind(level_idx))
		_grid.add_child(btn)
		_level_buttons.append(btn)
	_refresh_level_buttons()


func _refresh_level_buttons() -> void:
	for i: int in range(_level_buttons.size()):
		var btn: Button = _level_buttons[i]
		if GameManager.is_level_unlocked(i):
			btn.disabled = false
			btn.modulate = Color(1, 1, 1, 1)
			if i == GameManager.max_level_unlocked:
				btn.modulate = Color(0.3, 1.0, 0.5, 1)
		else:
			btn.disabled = true
			btn.modulate = Color(0.4, 0.4, 0.4, 1)


func _on_continue_button_pressed() -> void:
	var level: int = GameManager.max_level_unlocked
	GameManager.death_count = 0
	GameManager.load_level(level)


func _on_level_select_button_pressed() -> void:
	_main_panel.visible = false
	_level_select_panel.visible = true
	_refresh_level_buttons()


func _on_back_button_pressed() -> void:
	_level_select_panel.visible = false
	_main_panel.visible = true


func _on_level_button_pressed(level_index: int) -> void:
	GameManager.death_count = 0
	GameManager.load_level(level_index)
