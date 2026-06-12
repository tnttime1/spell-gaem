extends State

class_name MoveState

var spell

func enter(_prev_state : String = "")->void:
	spell = state_machine

func physics_update(delta: float)-> void:
	spell.position += spell.speed*Vector2.from_angle(spell.rotation) * delta

func handle_input(_event: InputEvent)->void:
	return
	if Input.is_action_just_pressed("spell alter 0"):
		state_machine.change_state("turnleftstate",0)
	if Input.is_action_just_pressed("spell alter 2"):
		state_machine.change_state("turnrightstate",0)
	if Input.is_action_just_pressed("spell alter 3"):
		state_machine.change_state("whirlstate",0)
