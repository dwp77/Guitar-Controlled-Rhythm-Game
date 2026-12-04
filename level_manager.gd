extends Node

@export var note_scene: PackedScene

var playing = false
var playing_level = "None"
var elapsed_time = 0.0
var cycle_num = 0

var level_paths = []
var level_names = []
var level_diffs = []
var level_scores = []
var level_notes = []

var ongoing_notes = []
var current_score = 0
var score_adder = 0.0
var creating_note_type = "None"

var current_input
# encoded as x_x
# Top String is 6p_x
# Open Notes are x_1
# strings are 1-6, notes are 1-4

func reset_loads():
	level_paths = ["res://levels/level_00.ini", "res://levels/level_01.ini", "res://levels/level_02.ini", "res://levels/level_03.ini", "res://levels/level_04.ini", "res://levels/level_05.ini", "res://levels/level_06.ini", "res://levels/level_07.ini", "res://levels/level_08.ini", "res://levels/level_09.ini", "res://levels/level_10.ini"]
	level_names = []
	level_diffs = []
	level_scores = []
	level_notes = []

func play_level(lvl_num):
	playing = true
	playing_level = lvl_num
	cycle_num = 0
	var total_notes = len(level_notes[playing_level]) - 1
	if total_notes == 0:
		score_adder = 0
	else:
		score_adder = 1000000.0 / total_notes

func indicate(note_spot):
	var this_note = note_scene.instantiate()
	add_child(this_note)
	this_note.set_type(note_spot, true)


func note_scored():
	current_score += score_adder

func check_scored(note_type, index):
	#print(note_type, " at ", index)
	ongoing_notes.remove_at(index)
	#print(ongoing_notes)
	if note_type == "END":
		level_ends()
	if current_input == note_type:
		note_scored()
	reset_input()

func check_current_cycle():
	if level_notes[playing_level].has(cycle_num):
		var new_note = level_notes[playing_level].get(cycle_num)
		
		# Debugs
		print("Note: ", new_note)
		
		# Real Version: Create the new note
		var this_note = note_scene.instantiate()
		add_child(this_note)
		ongoing_notes.append(this_note)
		this_note.set_type(new_note, false)
		
		# Degugs
		#print("Note object: ", this_note, " at ", ongoing_notes.find(this_note))
		#print(ongoing_notes)
	else:
		pass

func set_level_score(level, score):
	var config = ConfigFile.new()
	var err = config.load(level)
	if err == OK:
		# print("Loaded File for Saving: " + level)
		# print("Setting Score to: " + str(score))
		config.set_value("level", "level_passed_score", score)
		config.save(level)

func level_ends():
	playing = false
	set_level_score(level_paths[playing_level], current_score)
	playing_level = "None"
	current_score = 0
	$"/root/Main/HUD".go_to_menu()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reset_input()
	playing_level = "None"
	current_score = 0
	load_levels()
	test()

func get_lvl_name(lvl_num):
	return level_names[lvl_num]

func get_lvl_diff(lvl_num):
	return level_diffs[lvl_num]

func get_lvl_score(lvl_num):
	return level_scores[lvl_num]

func load_levels():
	reset_loads()
	for path in level_paths:
		var config = ConfigFile.new()
		var err = config.load(path)
		if err == OK:
			#print("Loaded file:" + path)
			for section in config.get_sections():
				# print(section)
				var lvl_name = config.get_value(section, "level_name")
				level_names.append(lvl_name)
				var lvl_diff = config.get_value(section, "level_diff")
				level_diffs.append(lvl_diff)
				var lvl_score = config.get_value(section, "level_passed_score")
				level_scores.append(lvl_score)
				var lvl_notes = config.get_value(section, "level_notes")
				level_notes.append(lvl_notes)
		else:
			print("Failed to load file:" + path)
			level_names.append("LOAD FAIL")
			level_diffs.append(0)
			level_scores.append(0)
			level_notes.append({0:"END"})

func _input(event):
	if playing == true:
		var action = false
		if event.is_action_pressed("1"):
			current_input = "1_1"
			action = true
		if event.is_action_pressed("2"):
			current_input = "2_1"
			action = true
		if event.is_action_pressed("3"):
			current_input = "3_1"
			action = true
		if event.is_action_pressed("4"):
			current_input = "4_1"
			action = true
		if event.is_action_pressed("5"):
			current_input = "5_1"
			action = true
		if event.is_action_pressed("6"):
			current_input = "6_1"
			action = true
		if event.is_action_pressed("q"):
			current_input = "1_2"
			action = true
		if event.is_action_pressed("w"):
			current_input = "2_2"
			action = true
		if event.is_action_pressed("e"):
			current_input = "3_2"
			action = true
		if event.is_action_pressed("r"):
			current_input = "4_2"
			action = true
		if event.is_action_pressed("t"):
			current_input = "5_2"
			action = true
		if event.is_action_pressed("y"):
			current_input = "6_2"
			action = true
		if event.is_action_pressed("a"):
			current_input = "1_3"
			action = true
		if event.is_action_pressed("s"):
			current_input = "2_3"
			action = true
		if event.is_action_pressed("d"):
			current_input = "3_3"
			action = true
		if event.is_action_pressed("f"):
			current_input = "4_3"
			action = true
		if event.is_action_pressed("g"):
			current_input = "5_3"
			action = true
		if event.is_action_pressed("h"):
			current_input = "6_3"
			action = true
		if event.is_action_pressed("z"):
			current_input = "1_4"
			action = true
		if event.is_action_pressed("x"):
			current_input = "2_4"
			action = true
		if event.is_action_pressed("c"):
			current_input = "3_4"
			action = true
		if event.is_action_pressed("v"):
			current_input = "4_4"
			action = true
		if event.is_action_pressed("b"):
			current_input = "5_4"
			action = true
		if event.is_action_pressed("n"):
			current_input = "6_4"
			action = true
		if action ==  true:
			indicate(current_input)

func reset_input():
	current_input = "None"

# Called every frame. 'delta' is the elapsed time since the previous frame.
# Frame-limited to 10 per second
func _process(delta: float) -> void:
	if elapsed_time > 0.1:
		elapsed_time = 0.0
		if playing == true:
			# step all notes forward
			for note_inst in ongoing_notes:
				note_inst.advance()
		# check if new notes need to be added
		if playing == true:
			check_current_cycle()
			print(current_input)
		cycle_num += 1
	else:
		elapsed_time += delta

func test():
	#print(level_names)
	pass
