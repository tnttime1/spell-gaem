extends StateMachine

enum spell_properties{MOVEMENT, ELEMENT}
@export var initial_states: Array[String]
var current_states: Array[State] = [null,null] # lets have there be 2 properties at once
var modify_property: int
var sprite2d: Sprite2D

var speed :int= 100
var player: CharacterBody2D

func _ready() -> void:
    for child in get_children():
        if child is State:
            states[child.name.to_lower()] = child
            child.state_machine = self
        if child is Sprite2D:
            sprite2d = child
    
    for i in initial_states.size():
        if initial_states[i]:
            change_state(initial_states[i].to_lower(),i)
    player = get_parent().get_parent()

func _process(delta: float) -> void:
    for state in current_states:
        if state:
            state.update(delta)

func _physics_process(delta: float) -> void:
    for state in current_states:
        if state:
            state.physics_update(delta)

func _input(event: InputEvent) -> void:
    modify_property = player.spell_attrib_idx
    current_states[modify_property].handle_input(event)

func change_state(new_state_name: String,old_state_index: int) ->void:
    $ChangeEffect.visible = true
    $Timer.start()
    if current_states[old_state_index]:
        current_states[old_state_index].exit()
        
    current_states[old_state_index] = states.get(new_state_name.to_lower())
        
    if current_states[old_state_index]:
        current_states[old_state_index].enter()
        
func effect_end()-> void:
    $ChangeEffect.visible = false
    
