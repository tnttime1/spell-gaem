extends ColorRect

var player: CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("spell alter 2"):
		self_modulate = Color("ffffff")
	else:
		self_modulate =  Color("008487")
	if Input.is_action_just_pressed("switch item"):
		var atlas_texture: AtlasTexture = get_child(0).texture as AtlasTexture
		match player.spell_attrib_idx:
			0:
				atlas_texture.atlas = load("res://spells/element/Pixel_Magic_Effects_Animations.png")
				atlas_texture.region = Rect2(64*9,0,64,64)
			1: 
				atlas_texture.atlas = load("res://spells/movement/arrows.png")
				atlas_texture.region = Rect2(16*2,0,16,16)
