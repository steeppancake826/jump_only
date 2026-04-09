extends Control

@onready var _title_label: Label = $CenterContainer/VBoxContainer/TitleLabel
@onready var _subtitle_label: Label = $CenterContainer/VBoxContainer/SubtitleLabel
@onready var _menu_button: Button = $CenterContainer/VBoxContainer/MenuButton

var _is_last_level: bool = false


func _ready() -> void:
	_is_last_level = GameManager.is_last_level()

	if _is_last_level:
		_title_label.text = "YOU WIN!"
		_subtitle_label.text = "Deaths: %d" % GameManager.death_count
		_menu_button.visible = true
	else:
		_title_label.text = "Level Complete!"
		_subtitle_label.text = "Get ready..."
		_menu_button.visible = false
		# Auto-advance after 1.5 seconds
		var timer: SceneTreeTimer = get_tree().create_timer(1.5)
		timer.timeout.connect(_advance)


func _advance() -> void:
	GameManager.current_level_index += 1
	GameManager.load_level(GameManager.current_level_index)


func _input(event: InputEvent) -> void:
	if not _is_last_level and event is InputEventMouseButton and event.pressed:
		_advance()


func _on_menu_button_pressed() -> void:
	GameManager.go_to_menu()
