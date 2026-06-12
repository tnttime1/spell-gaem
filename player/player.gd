extends CharacterBody2D

## inventory, one spell and the amount
var spell1 :Array[String] = ["TurnLeftState", "FireState"]
var spell2 :Array[String] = ["MoveState", "DarkState"]
var spell3 :Array[String] = ["TurnRightState", "WaterState"]
var spell4 :Array[String] = ["WhirlState", "AirState"]

var inventory = [
	spell1,
	spell2,
	spell3,
	spell4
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

var mouse_angle

func _ready() -> void:
	$PlayerSpells.top_level = true
	get_tree().call_group('ui','initialise',max_mana)
	player_spells = $PlayerSpells
	$"spell ui".hide()


func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("left","right","up","down")
	velocity = direction * speed
	move_and_slide()
	mouse_angle = get_angle_to(get_global_mouse_position())
	
	##TODO
	if(Input.is_action_just_pressed("spell alter 2")):
		$"spell ui".show()
	elif Input.is_action_just_released("spell alter 2"):
		$"spell ui".hide()
	elif !$"spell ui".is_visible_in_tree():
		mana_handler()
		
	## speel and player facing direction
	if mouse_angle > PI/2.0 || mouse_angle < -PI/2.0:
		$Sprite2D.flip_h = true
		$Sprite2D.position = Vector2(-5,0)
	else:
		$Sprite2D.flip_h = false
		$Sprite2D.position = Vector2(5,0)
	$SpellCrosair.position = Vector2.from_angle(mouse_angle) * 80
	

	
	## switches which spell item is being used
	#if (Input.is_action_just_pressed("switch item")):
		#hotbar_slot = (hotbar_slot + 2) % inventory.size()
		#spell_attrib_idx = (1 + spell_attrib_idx) % total_spell_attrib

func cast_spell(spell_properties: Array[String]):
	## relevant player child nodes
	var new_spell = template_spell.instantiate()
	
	new_spell.initial_states = spell_properties
	#modify.connect(new_spell.change_spell)
	player_spells.add_child(new_spell)
	new_spell.position = $SpellCrosair.global_position
	new_spell.rotation = self.get_angle_to(get_global_mouse_position())
	new_spell.modify_property = spell_attrib_idx

func get_spell()->Array:
	if hotbar_slot != -1:
		return inventory[hotbar_slot]
	return []

func mana_handler()->void:
	## the button presss to cast a spell
	if (Input.is_action_just_pressed("shoot") && current_mana >= 1 && hotbar_slot != inventory.size()):
		current_mana -= 1
		get_tree().call_group('ui','change_mana',current_mana)

		## array of all spell properties [movement, element image]
		cast_spell(inventory[hotbar_slot])
		
	elif Input.is_action_just_pressed("shoot"):
		pass
	if Input.is_action_just_pressed("spell alter 3"):
		current_mana = max_mana
		get_tree().call_group('ui','change_mana',current_mana)
