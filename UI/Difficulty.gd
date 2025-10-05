extends OptionButton

func _ready() -> void:
	self.selected = SettingsManager.get_value("last_selected_difficulty")
	self.item_selected.connect(_on_item_selected)


func _on_item_selected(index: int) -> void:
	SettingsManager.set_value("last_selected_difficulty", index)
