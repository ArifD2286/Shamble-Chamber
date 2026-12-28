extends Control

# Notes/revision:
# Im using the same code from an old project again, it does seem long but i'll try to improvise
# from what i've learnt so far

@onready var dialogue = $Text
@onready var back_b = $Back
@onready var next_b = $Next
@onready var textbox_t = $Textbox
@onready var game_poster = $TextureRect2
@onready var start_button = $Button
var playing = false
var _state := "Dialogue 1"

func _ready() -> void:
	dialogue.visible = false
	back_b.visible = false
	next_b.visible = false
	textbox_t.visible = false
	next_b.pressed.connect(_next_button_pressed)
	back_b.pressed.connect(_back_button_pressed)
	start_button.pressed.connect(_start_tutorial_pressed)
	playing = false


func _start_tutorial_pressed() -> void:
	dialogue.visible = true
	start_button.fade_out()
	game_poster.fade_out()
	back_b.fade_in()
	next_b.fade_in()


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
	dialogue.visible = true
	match _state:
		"Dialogue 1":
			dialogue.text = "Infinite salutations player!"
		"Dialogue 2":
			dialogue.text = "Welcome to Shamble Chamber"
		"Dialogue 3":
			dialogue.text = "Yes its a funny name"
		"Dialogue 4":
			dialogue.text = "I just used the online dictionary and searched for synonyms and landed with that"
		"Dialogue 5":
			dialogue.text = "And I'm kinda bad at making decisions"
		"Dialogue 6":
			dialogue.text = "So that set aside, here's how to play this game"
		"Dialogue 7":
			dialogue.text = "The aim of the game is to survive as long as possible..."
		"Dialogue 8":
			dialogue.text = "...while different types of zombies charge towards you."
		"Dialogue 9":
			dialogue.text = "The controls for movements are [ W A S D ]"
		"Dialogue 10":
			dialogue.text = "Switching between weapons would be [ 1 2 3 ], but unfortunately there are only two guns for now"
		"Dialogue 11":
			dialogue.text = "Reloading the weapons would be [ R ]"
		"Dialogue 12":
			dialogue.text = ""
