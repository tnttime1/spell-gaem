extends CharacterBody2D

## these are the buttons that trigger spell alterations
var modify_button = ["spell alter 0","spell alter 1","spell alter 2", "spell alter 3"]
## inventory, one spell and the amount
var spell1 :Array[String] = ["TurnLeftState", "WaterState"]
var spell2 :Array[String] = ["MoveState", "WaterState"]
var spell3 :Array[String] = ["TurnRightState", "FireState"]
var spell4 :Array[String] = ["MoveState", "FireState"]

var inventory = [
	spell1,2,
	spell2,2,
	spell3,2,
	spell4,2
	]

## all direct spell information
@export var template_spell:PackedScene = load("res://spells/spell.tscn")
var player_spells: Node2D
var spell_attrib_idx : int = 0
var total_spell_attrib : int = 2

## the inventory position the player is currently pointing at
var hotbar_slot: int = 0

var direction:Vector2
var speed:float = 300.0
var max_mana:int = 20
var current_mana:int = max_mana


## Emitted when hittng modify keys 1-4
#signal modify(property: int,primary_spell:int)

func _ready() -> void:
	$PlayerSpells.top_level = true
	get_tree().call_group('ui','initialise',max_mana)
	player_spells = $PlayerSpells

func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("left","right","up","down")
	velocity = direction * speed
	move_and_slide()
	
	## spell crossair facing the direction of the mouse and 80 pixels away from character
	$SpellCrosair.position = Vector2.from_angle(get_angle_to(get_global_mouse_position())) * 80
	
	## the button presss to cast a spell
	if (Input.is_action_just_pressed("shoot") && current_mana >= 2):
		current_mana -= 2
		get_tree().call_group('ui','change_mana',current_mana)

		## array of all spell properties [movement, element image]
		cast_spell(inventory.get(hotbar_slot))
		
	elif Input.is_action_just_pressed("shoot"):
		OS.alert("nuh uh :)")
		
	if Input.is_action_just_pressed("spell alter 3"):
		current_mana = max_mana
		get_tree().call_group('ui','change_mana',current_mana)


	## switches which spell item is being used
	if (Input.is_action_just_pressed("switch item")):
		hotbar_slot = (hotbar_slot + 2) % inventory.size()
		spell_attrib_idx = (1 + spell_attrib_idx) % total_spell_attrib

func cast_spell(spell_properties: Array[String]):
	## relevant player child nodes
	var new_spell = template_spell.instantiate()
	
	new_spell.initial_states = spell_properties
	#modify.connect(new_spell.change_spell)
	player_spells.add_child(new_spell)
	new_spell.position = $SpellCrosair.global_position
	new_spell.rotation = self.get_angle_to(get_global_mouse_position())
	new_spell.modify_property = spell_attrib_idx
