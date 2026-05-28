extends State
class_name WaterState

var spell : Node

func enter(_prev_state : String = "")->void:
	spell = state_machine
	spell.sprite2d.region_rect = Rect2(64*2,0,64,64)

func handle_input(_event: InputEvent)->void:
	if Input.is_action_just_pressed("spell alter 0"):
		state_machine.change_state("firestate",1)
	if Input.is_action_just_pressed("spell alter 2"):
		state_machine.change_state("airstate",1)
	if Input.is_action_just_pressed("spell alter 3"):
		state_machine.change_state("darkstate",1)
