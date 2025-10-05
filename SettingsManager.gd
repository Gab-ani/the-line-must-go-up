extends Node

const SAVE_PATH := "res://settings.cfg"
var values : Dictionary = {
	"last_selected_difficulty": 2       
}


# PUBLIC API
func set_value(key: String, val) -> void:
	values[key] = val
	save() 

func get_value(key: String, default_value = null):
	if values.has(key):
		return values[key]
	return default_value


# INTERNAL
func _ready():
	load_settings()

	
func load_settings() -> void:
	var cfg := ConfigFile.new()
	var err = cfg.load(SAVE_PATH)
	if err != OK:
		print("Settings file not found, using defaults")
		save() 
		return

	for key in values.keys():
		values[key] = cfg.get_value("settings", key, values[key])


func save() -> void:
	var cfg := ConfigFile.new()
	for key in values.keys():
		cfg.set_value("settings", key, values[key])
	var err = cfg.save(SAVE_PATH)
	if err != OK:
		push_error("Failed to save settings! Code: %s" % err)
