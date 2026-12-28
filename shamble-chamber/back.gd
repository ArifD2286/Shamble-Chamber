extends CanvasItem

# Notes:
# I just use the same code from an old project :) 


@export var fade_duration: float = 2.0
var _fade_state: String = "Hidden"
var _fade_t: float = 0.0

func _ready() -> void:
	modulate.a = 0.0
	visible = false


func _process(delta: float) -> void:
	match _fade_state:
		"Fading in":
			_fade_t += delta
			_fade_t = clamp(_fade_t, 0.0, fade_duration)
			modulate.a = (1.0 - cos(PI * _fade_t / fade_duration)) / 2.0
			if _fade_t >= fade_duration:
				_fade_state = "Shown"
		"Fading out":
			_fade_t += delta
			_fade_t = clamp(_fade_t, 0.0, fade_duration)
			# The cosine equation is to make the fading effect, starting at the max value
			# then gradually go down to 0
			modulate.a = 1.0 - (1.0 - cos(PI * _fade_t / fade_duration)) / 2.0
			if _fade_t >= fade_duration:
				_fade_state = "Hidden"
				visible = false

# These functions would be called later in Tutorial node (control type) and be 
# connected to the buttons
func fade_in() -> void:
	visible = true
	_fade_state = "Fading in"
	_fade_t = 0.0


func fade_out() -> void:
	_fade_state = "Fading out"
	_fade_t = 0.0
