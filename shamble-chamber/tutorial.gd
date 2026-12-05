extends Control

# Notes/revision:
# Im using the same code from an old project again, it does seem long but i'll try to improvise
# from what i've learnt so far

@onready var text = $Text
@onready var back_b = $Back
@onready var next_b = $Next
@onready var textbox_t = $Textbox

var _state := "Dialogue 1"

func _ready() -> void:
	text.visible = false
	back_b.visible = false
	next_b.visible = false
	textbox_t.visible = false
	next_b.pressed.connect()
	back_b.pressed.connect()


func _start_tutorial_pressed() -> void:
	text.visible = true
	back_b.visible = true
	next_b.visible = true


func _next_button_pressed() -> void:
	match _state:
		"Dialogue 1":
			_state = "Dialogue 2"
		"Dialogue 2":
			_state = "Dialogue 3"
		"Dialogue 3":
			_state = "Dialogue 4"
		"Dialogue 4":
			_state = "Dialogue 5"


func _back_button_pressed() -> void:
	match _state:
		"Dialogue 1":
			_state = "Tutorial end"
		"Dialogue 2":
			_state = "Dialogue 1"
		"Dialogue 3":
			_state = "Dialogue 2"
		"Dialogue 4":
			_state = "Dialogue 3"


func update_display() -> void:
	text.visible = true
	
	
