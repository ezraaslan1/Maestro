extends AudioStreamPlayer

var beat_length: float
var elapsed: float = 0.0

var base_hue: float = 0.9  
var base_sat: float = 0.7
var base_val: float = 0.8

func _ready():
	beat_length = 60.0 / Global.tempo
	elapsed = beat_length # start on-beat

func _process(delta):
	# --- Update beat length from global tempo ---
	beat_length = 60.0 / Global.tempo
	elapsed = beat_length

	# --- Modulation values ---
	var hue_mod = fposmod((pitch_scale - 0.5) / 1.5, 1.0)
	var sat_mod = clamp((Global.tempo - 40) / 160.0, 0.0, 1.0)
	var val_mod = clamp((volume_db + 40.0) / 50.0, 0.0, 1.0)


	# --- Apply on top of base ---
	var hue = fposmod(base_hue + hue_mod * 0.2, 1.0)
	var sat = clamp(base_sat + (sat_mod - 0.5) * 0.5, 0.0, 1.0)
	var val = clamp(base_val + (val_mod - 0.5) * 0.5, 0.0, 1.0)

	var col = $"../ColorRect3".color
	col.h = hue
	col.s = sat
	col.v = val
	$"../ColorRect3".color = col

	# --- Beat scheduling ---
	elapsed += delta
	if elapsed >= beat_length:
		# Only trigger a new note if nothing is already playing
		if not playing:
			play()
		elapsed = 0.0
