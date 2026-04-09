extends Node
class_name GameManagerClass

const SAVE_PATH: String = "user://save_data.json"
const TOTAL_LEVELS: int = 100

var current_level_index: int = 0
var death_count: int = 0
var max_level_unlocked: int = 0
var deaths_total: int = 0

var _level_scenes: Array[String] = []


func _ready() -> void:
	for i: int in range(1, TOTAL_LEVELS + 1):
		_level_scenes.append("res://scenes/levels/level_%d.tscn" % i)
	load_save()


func load_level(index: int) -> void:
	current_level_index = index
	if index >= 0 and index < _level_scenes.size():
		get_tree().change_scene_to_file(_level_scenes[index])
	else:
		go_to_menu()


func next_level() -> void:
	# Update max unlocked if this is a new highest
	if current_level_index + 1 > max_level_unlocked:
		max_level_unlocked = current_level_index + 1
		save_game()
	get_tree().change_scene_to_file("res://scenes/level_complete.tscn")


func restart_level() -> void:
	load_level(current_level_index)


func go_to_menu() -> void:
	current_level_index = 0
	death_count = 0
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func is_last_level() -> bool:
	return current_level_index >= _level_scenes.size() - 1


func add_death() -> void:
	death_count += 1
	deaths_total += 1


func is_level_unlocked(level_index: int) -> bool:
	return level_index <= max_level_unlocked


func save_game() -> void:
	var data: Dictionary = {
		"max_level_unlocked": max_level_unlocked,
		"deaths_total": deaths_total,
	}
	var file: FileAccess = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data))
		file.close()


func load_save() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file: FileAccess = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not file:
		return
	var json: JSON = JSON.new()
	var error: Error = json.parse(file.get_as_text())
	file.close()
	if error != OK:
		return
	var data: Variant = json.data
	if data is Dictionary:
		max_level_unlocked = int(data.get("max_level_unlocked", 0))
		deaths_total = int(data.get("deaths_total", 0))


func reset_save() -> void:
	max_level_unlocked = 0
	deaths_total = 0
	death_count = 0
	save_game()
