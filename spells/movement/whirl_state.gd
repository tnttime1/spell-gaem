extends State
class_name WhirlState

var spell : Node 
var spin_degree: float = 40

func enter(_prev_state : String = "")->void:
	print("turn state in")
	spell = state_machine

func physics_update(_delta: float)-> void:
	spell.rotation_degrees += spin_degree*_delta
	spin_degree += 5*_delta
	spell.position += spell.speed*Vector2.from_angle(spell.rotation) * _delta*1.5
	
func handle_input(_event: InputEvent)->void:
	if Input.is_action_just_pressed("spell alter 0"):
		state_machine.change_state("turnleftstate",0)
	if Input.is_action_just_pressed("spell alter 1"):
		state_machine.change_state("movestate",0)
	if Input.is_action_just_pressed("spell alter 2"):
		state_machine.change_state("turnrightstate",0)
