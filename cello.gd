extends AudioStreamPlayer

var beat_length: float
var elapsed: float = 0.0

func _ready():
	$"../ColorRect".set_color(Color(1,1,1,1))
	beat_length = 60.0 / Global.tempo
	elapsed = beat_length # on beat

func _process(delta):
	
	# pitch_scale is usually around 0.5–2.0, so normalize it
	var hue = fposmod(pitch_scale * 0.2, 1.0)  # wrap between 0–1
	# ----- Tempo → Saturation -----
	# tempo might be 40–200 → map to 0–1
	var sat = clamp((Global.tempo - 40) / 160.0, 0.0, 1.0)
	# ----- Volume → Value -----
	# volume_db is between -40 and +10 → map to 0–1
	var val = clamp((volume_db + 40.0) / 50.0, 0.0, 1.0)

	var col = $"../ColorRect".color
	col.h = hue
	col.s = sat
	col.v = val
	$"../ColorRect".color = col
	beat_length = 60.0 / Global.tempo
	elapsed += delta
	if elapsed >= beat_length:
		play()
		elapsed -= beat_length
