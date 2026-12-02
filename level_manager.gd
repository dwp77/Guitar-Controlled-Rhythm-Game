extends Node

var playing = false
var playing_level = "None"
var elapsed_time = 0.0

var level_paths = ["res://levels/level_00.ini", "res://levels/level_01.ini", "res://levels/level_02.ini", "res://levels/level_03.ini", "res://levels/level_04.ini", "res://levels/level_05.ini", "res://levels/level_06.ini", "res://levels/level_07.ini", "res://levels/level_08.ini", "res://levels/level_09.ini", "res://levels/level_10.ini"]
var level_names = []
var level_diffs = []
var level_scores = []
var level_notes = []

var ongoing_notes = []

var current_input
# encoded as x_x
# Top String is 1_x
# Open Notes are x_1
# strings are 1-6, notes are 1-4


func play_level(lvl_num):
	playing = true
	# Load a level, store it in playing_level.

func level_ends():
	playing = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reset_input()
	# load_levels()
	

func _input(event):
	if playing == true:
		if event.is_action_pressed("1"):
			current_input = "1_1"
		if event.is_action_pressed("2"):
			current_input = "2_1"
		if event.is_action_pressed("3"):
			current_input = "3_1"
		if event.is_action_pressed("4"):
			current_input = "4_1"
		if event.is_action_pressed("5"):
			current_input = "5_1"
		if event.is_action_pressed("6"):
			current_input = "6_1"
		if event.is_action_pressed("q"):
				current_input = "1_2"
		if event.is_action_pressed("w"):
			current_input = "2_2"
		if event.is_action_pressed("e"):
			current_input = "3_2"
		if event.is_action_pressed("r"):
			current_input = "4_2"
		if event.is_action_pressed("t"):
			current_input = "5_2"
		if event.is_action_pressed("y"):
			current_input = "6_2"
		if event.is_action_pressed("a"):
			current_input = "1_3"
		if event.is_action_pressed("s"):
			current_input = "2_3"
		if event.is_action_pressed("d"):
			current_input = "3_3"
		if event.is_action_pressed("f"):
			current_input = "4_3"
		if event.is_action_pressed("g"):
			current_input = "5_3"
		if event.is_action_pressed("h"):
			current_input = "6_3"
		if event.is_action_pressed("z"):
			current_input = "1_4"
		if event.is_action_pressed("x"):
			current_input = "2_4"
		if event.is_action_pressed("c"):
			current_input = "3_4"
		if event.is_action_pressed("v"):
			current_input = "4_4"
		if event.is_action_pressed("b"):
			current_input = "5_4"
		if event.is_action_pressed("n"):
			current_input = "6_4"

func reset_input():
	current_input = "None"

# Called every frame. 'delta' is the elapsed time since the previous frame.
# Frame-limited to 10 per second
func _process(delta: float) -> void:
	if elapsed_time > 0.1:
		elapsed_time = 0.0
		if playing == true:
			# step all notes forward
			for note in ongoing_notes:
				pass
			# check if new notes need to be added
			
			# check if level ended somehow ?
			print(current_input)
	else:
		elapsed_time += delta
