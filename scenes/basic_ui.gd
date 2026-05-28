extends CanvasLayer



# to change mana visuals
func change_mana(current_mana):
	$VBoxContainer/ProgressBar.value = current_mana
	current_mana = str(current_mana)
	$VBoxContainer/ProgressBar/Label.text = current_mana

func initialise(max_mana):
	$VBoxContainer/ProgressBar.max_value = max_mana
	$VBoxContainer/ProgressBar.value = max_mana
	max_mana = str(max_mana)
	$VBoxContainer/ProgressBar/Label.text = max_mana
