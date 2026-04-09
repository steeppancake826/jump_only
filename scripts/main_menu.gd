extends Control


func _on_play_button_pressed() -> void:
	GameManager.current_level_index = 0
	GameManager.death_count = 0
	GameManager.load_level(0)
