@tool
extends Control
class_name ToggleableMenu

var on_screen : bool = true

@export_tool_button("appear") var app = appear
@export_tool_button("disappear") var dis = disappear

func appear():
	print("appear")
	if !on_screen:
		offset_transform_position.x = 0
		on_screen = true
	pass

func disappear():
	if on_screen:
		offset_transform_position.x = 10000
		on_screen = false
	pass
