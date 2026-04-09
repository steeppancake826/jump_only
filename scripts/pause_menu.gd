extends CanvasLayer

@onready var _pause_panel: PanelContainer = $Overlay/PausePanel
@onready var _settings_panel: PanelContainer = $Overlay/SettingsPanel
@onready var _confirm_dialog: PanelContainer = $Overlay/ConfirmDialog
@onready var _master_slider: HSlider = $Overlay/SettingsPanel/MarginContainer/VBoxContainer/MasterRow/MasterSlider
@onready var _sfx_slider: HSlider = $Overlay/SettingsPanel/MarginContainer/VBoxContainer/SfxRow/SfxSlider


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	_settings_panel.visible = false
	_confirm_dialog.visible = false
	var master_idx: int = AudioServer.get_bus_index("Master")
	_master_slider.value = db_to_linear(AudioServer.get_bus_volume_db(master_idx))


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if get_tree().paused:
			_unpause()
		else:
			_pause()
		get_viewport().set_input_as_handled()


func _pause() -> void:
	visible = true
	_pause_panel.visible = true
	_settings_panel.visible = false
	_confirm_dialog.visible = false
	get_tree().paused = true


func _unpause() -> void:
	visible = false
	get_tree().paused = false


func _on_resume_button_pressed() -> void:
	_unpause()


func _on_settings_button_pressed() -> void:
	_pause_panel.visible = false
	_settings_panel.visible = true


func _on_menu_button_pressed() -> void:
	_unpause()
	GameManager.go_to_menu()


func _on_settings_back_button_pressed() -> void:
	_settings_panel.visible = false
	_pause_panel.visible = true


func _on_master_slider_value_changed(value: float) -> void:
	var master_idx: int = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(master_idx, linear_to_db(value))


func _on_sfx_slider_value_changed(value: float) -> void:
	# Placeholder for future SFX bus
	pass


func _on_reset_save_button_pressed() -> void:
	_confirm_dialog.visible = true


func _on_confirm_yes_pressed() -> void:
	GameManager.reset_save()
	_confirm_dialog.visible = false


func _on_confirm_no_pressed() -> void:
	_confirm_dialog.visible = false
