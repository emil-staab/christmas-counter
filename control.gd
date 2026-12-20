extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	add_theme_font_override("font", load("res://RubikSprayPaint-Regular.ttf"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
