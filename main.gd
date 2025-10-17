extends Node2D

var type = "cello"
var instruments = 4

var beat_length: float
var elapsed: float = 0.0


func _on_celloarea_mouse_entered():
	type = "cello"


func _on_violaarea_mouse_entered():
	type = "viola"


func _on_violinarea_mouse_entered():
	type = "violin"
	

func _on_pianoarea_mouse_entered():
	type = "piano"
	

	
func _update_combo_color():
	var colors = [
		$ColorRect.color,
		$ColorRect2.color,
		$ColorRect3.color,
		$ColorRect4.color
	]
	
	var avg_h: float = 0.0
	var avg_s: float = 0.0
	var avg_v: float = 0.0
	
	for c in colors:
		avg_h += c.h
		avg_s += c.s
		avg_v += c.v
	
	avg_h /= colors.size()
	avg_s /= colors.size()
	avg_v /= colors.size()
	
	$total.color = Color.from_hsv(avg_h, avg_s, avg_v, 1.0)

	
	
func _process(delta):
	_update_combo_color()
	for i in get_tree().get_nodes_in_group(type):
		 #tempo control
		if Input.is_action_pressed("ui_up"):
			Global.tempo = max(10, Global.tempo + 1)
			beat_length = 60.0 / Global.tempo
		elif Input.is_action_pressed("ui_down"):
			Global.tempo -= 1
			beat_length = 60.0 / Global.tempo

		# volume control
		if Input.is_action_pressed("w"):
			i.volume_db += 1
		elif Input.is_action_pressed("s"):
			i.volume_db -= 1
		#volume_db = clamp(volume_db, -40, 10)
		
		#pitch control
		if Input.is_action_just_pressed("ui_right"):
			i.pitch_scale += 1
		elif Input.is_action_just_pressed("ui_left"):
			i.pitch_scale -= 1
			
			
		if $total.color == $target.color:
			print("Match!")
