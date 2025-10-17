extends AudioStreamPlayer

var beat_length: float
var elapsed: float = 0.0

var base_hue: float = .31 
var base_sat: float = 0.92
var base_val: float = 0.11

func _ready():
	beat_length = 60.0 / Global.tempo
	elapsed = beat_length / 2

func _process(delta):
	
	
	beat_length = 60.0 / Global.tempo

	var hue_mod = fposmod((pitch_scale - 0.5) / 1.5, 1.0)
	var sat_mod = clamp((Global.tempo - 40) / 160.0, 0.0, 1.0)
	var val_mod = clamp((volume_db + 40.0) / 50.0, 0.0, 1.0)

	var hue = fposmod(base_hue + hue_mod * 0.2, 1.0)
	var sat = clamp(base_sat + (sat_mod - 0.5) * 0.5, 0.0, 1.0)
	var val = clamp(base_val + (val_mod - 0.5) * 0.5, 0.0, 1.0)

	var col = $"../ColorRect4".color
	col.h = hue
	col.s = sat
	col.v = val
	$"../ColorRect4".color = col

	elapsed += delta
	if elapsed >= beat_length:
		if not playing:
			play(.5)
		elapsed = 0.0
