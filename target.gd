extends ColorRect

#var hue = randf()
#var sat = randf()
#var val = randf()

var hue = .5
var sat = .36
var val = .79

func _ready():
	$".".color = Color.from_hsv(hue, sat, val, 1.0)
