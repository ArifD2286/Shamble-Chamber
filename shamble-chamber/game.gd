extends Node2D

# Notes/revision:


@onready var spawn_points: Array[Node] = $SpawnPoints.get_children()
@onready var timer_label: Label = $CanvasLayer/Timer
@onready var game_over: Label = $CanvasLayer/GameOver
@onready var textbox: ColorRect = $CanvasLayer/ColorRect2
@onready var tutorial = $CanvasLayer/Tutorial
@export var zombie_scene: PackedScene
@export var amt_per_rounds: int = 8
@export var max_zombies: int = 24
@export var zombie_types: Array[ZombieData]
var survived := 0.0
var spawn_id := 0

func _ready() -> void:
	tutorial.visible = true
	tutorial._start_tutorial()
	print("Tutorial visible and started")

func _on_timer_timeout() -> void:
	var my_id := spawn_id
	for i in amt_per_rounds:
		if get_tree().get_nodes_in_group("zombie").size() >= max_zombies and tutorial.playing == false:
			return
		var zombie := zombie_scene.instantiate()
		zombie.data = zombie_types.pick_random()
		add_child(zombie)
		zombie.global_position = spawn_points.pick_random().global_position
		# the line below makes a cooldown between each zombie so that they don't 
		# stack and get stuck in each other
		await get_tree().create_timer(0.5).timeout
		if my_id != spawn_id:
			return


func _process(delta: float) -> void:
	survived += delta
	# [%02d] is a placeholder to display numbers as 2 digits, for example 2 becomes 02.
	# [floori()] rounds the decimal number down to the nearest whole number, so even if the value
	# is 4.9, it would round to 4.0.
	# We do this because if we do [survived / 60.0] it would return a number as minutes with decimal
	# so we just round it down.
	# For round up it would be [ceili()]
	timer_label.text = "%02d:%02d" % [floori(survived / 60.0), int(survived) % 60]


func restart_game() -> void:
	spawn_id += 1
	for zombie in get_tree().get_nodes_in_group("zombie"):
		zombie.queue_free()
	for bullet in get_tree().get_nodes_in_group("bullet"):
		bullet.queue_free()
	survived = 0.0
	game_over.visible = false
	textbox.visible = false
	$Player.reset()
	$Timer.start()
	get_tree().paused = false
