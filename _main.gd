extends Node

onready var viewport :Viewport= $ViewportContainer/_viewport
onready var mouse := $mouse_pos

var def_screen_size : Vector2 = OS.get_real_window_size()
var screen_scale : float = 1

func _ready():
	#ProjectSettings.set( "display/window/size/width" , def_screen_size.x )
	#ProjectSettings.set( "display/window/size/height" , def_screen_size.y )
	def_screen_size = Vector2( ProjectSettings.get( "display/window/size/width") , ProjectSettings.get( "display/window/size/height") )
	viewport.size = def_screen_size
	call_deferred("set_render_scale",screen_scale)
	pass

func _on_HSlider_value_changed(value):
	set_render_scale(value)
	pass

func set_render_scale(val:float):
	screen_scale = val
	viewport.size = def_screen_size * val
	pass

