extends Control

@export var bgcolor:Color
@export var line_color:Color

@export var options:Array = []

@export var outer_radius :float = 256
@export var inner_radius :float = 128
@export var highlight_factor :float = 1.2
@export var line_width :int = 4

@export var sprite_size :Vector2 = Vector2(64,64)
var selected:int = -1	
const ICONS:Texture2D = preload("res://spells/element/Pixel_Magic_Effects_Animations.png")
var sprite_dictionary:Dictionary = {0:0,1:4,2:2,3:9}

var player:CharacterBody2D

func _ready() -> void:
	player = get_parent()
	if player:
		options = player.inventory

func _draw() -> void:

	if options.is_empty():
		return
	
	var slice_angle := TAU / options.size()
	
	for i in options.size():
		var start = i * slice_angle + PI
		var end = start + slice_angle
		var color := get_slice_color(i)
		
		draw_slice(start,end,color,i)
		
func get_slice_color(index: int) -> Color:
	var color := Color.from_hsv(
		fmod(bgcolor.h + float(index) / options.size(), 1.0),
		bgcolor.s,
		bgcolor.v,
		bgcolor.a
	)
	if index == selected:
		color.a = 1.0
		color.v = 1.0
	return color
	
func draw_slice(start_angle: float,end_angle: float,color: Color,index: int) -> void:
	var outer := outer_radius
	var mid_angle := (start_angle + end_angle) * 0.5
	
	if index == selected:
		outer *= highlight_factor
		
	var poly := PackedVector2Array([
		Vector2.from_angle(start_angle) * inner_radius,
		Vector2.from_angle(start_angle) * outer,
		Vector2.from_angle(mid_angle) * outer,
		Vector2.from_angle(end_angle) * outer,
		Vector2.from_angle(end_angle) * inner_radius,
		Vector2.from_angle(mid_angle) * inner_radius,
	])

	draw_polygon(poly, PackedColorArray([color]))

	var sprite_pos :Vector2 = (Vector2.from_angle(mid_angle) * ((inner_radius + outer) * 0.5) - sprite_size * 0.5)

	draw_texture_rect_region(ICONS,Rect2(sprite_pos, sprite_size),Rect2(64 * sprite_dictionary[index], 0, 64, 64))

func _process(_delta: float) -> void:
	var mouse_pos = get_local_mouse_position()
	var mouse_dis = mouse_pos.length() 
	var mouse_rad
	if mouse_dis < inner_radius:
		selected = -1
	else:
		mouse_rad = mouse_pos.angle() + PI
		selected = floor(options.size() * mouse_rad/TAU )
	if Input.is_action_just_pressed("shoot") && self.is_visible_in_tree():
		player.hotbar_slot = selected
		await get_tree().create_timer(0.2).timeout
		self.hide()
	
	queue_redraw()
	
	
