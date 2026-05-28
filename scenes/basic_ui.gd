extends CanvasLayer
var abilities: HBoxContainer
var player: CharacterBody2D
# to change mana visuals
func change_mana(current_mana):
	$VBoxContainer/HBoxContainer/ProgressBar.value = current_mana
	current_mana = str(current_mana)
	$VBoxContainer/HBoxContainer/ProgressBar/Label.text = current_mana

func initialise(max_mana):
	$VBoxContainer/HBoxContainer/ProgressBar.max_value = max_mana
	$VBoxContainer/HBoxContainer/ProgressBar.value = max_mana
	max_mana = str(max_mana)
	$VBoxContainer/HBoxContainer/ProgressBar/Label.text = max_mana
	player = get_parent()
	abilities = $HBoxContainer/MarginContainer/HBoxContainer
	$"HBoxContainer/MarginContainer/HBoxContainer/item slot0".player = player
	$"HBoxContainer/MarginContainer/HBoxContainer/item slot1".player = player
	$"HBoxContainer/MarginContainer/HBoxContainer/item slot2".player = player
	$"HBoxContainer/MarginContainer/HBoxContainer/item slot3".player = player
