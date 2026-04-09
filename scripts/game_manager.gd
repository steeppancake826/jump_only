extends Node
class_name GameManagerClass

const LEVEL_SCENES: Array[String] = [
	"res://scenes/levels/level_1.tscn",
	"res://scenes/levels/level_2.tscn",
	"res://scenes/levels/level_3.tscn",
	"res://scenes/levels/level_4.tscn",
	"res://scenes/levels/level_5.tscn",
]

var current_level_index: int = 0
var death_count: int = 0


func load_level(index: int) -> void:
	current_level_index = index
	if index >= 0 and index < LEVEL_SCENES.size():
		get_tree().change_scene_to_file(LEVEL_SCENES[index])
	else:
		go_to_menu()


func next_level() -> void:
	if current_level_index + 1 < LEVEL_SCENES.size():
		get_tree().change_scene_to_file("res://scenes/level_complete.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/level_complete.tscn")


func restart_level() -> void:
	load_level(current_level_index)


func go_to_menu() -> void:
	current_level_index = 0
	death_count = 0
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func is_last_level() -> bool:
	return current_level_index >= LEVEL_SCENES.size() - 1


func add_death() -> void:
	death_count += 1
