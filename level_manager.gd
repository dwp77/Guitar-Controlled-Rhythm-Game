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
var level_audios = []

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
	if level_names[lvl_num] == "Tutorial":
		await show_tutorial_welcome()
		await show_tutorial_open_strings()
		await show_tutorial_frets()
		await show_tutorial_timing()

	playing = true
	playing_level = lvl_num
	cycle_num = 0
	var total_notes = len(level_notes[playing_level]) - 1
	if total_notes == 0:
		score_adder = 0
	else:
		score_adder = 1000000.0 / total_notes

func play_music():
	if level_names[playing_level] == "Prancing in the Plains":
		$"/root/Main/music_prancing".play()
	if level_names[playing_level] == "Hike":
		$"/root/Main/music_hike".play()
	if level_names[playing_level] == "Sprout":
		$"/root/Main/music_sprout".play()

func stop_music():
	if level_names[playing_level] == "Prancing in the Plains":
		$"/root/Main/Prancing in the Plains".stop()
	if level_names[playing_level] == "Hike":
		$"/root/Main/Hike".stop()
	if level_names[playing_level] == "Sprout":
		$"/root/Main/music_sprout".stop()

func indicate(note_spot):
	var this_note = note_scene.instantiate()
	add_child(this_note)
	this_note.set_type(note_spot, true)

func note_scored():
	current_score += score_adder
	$"/root/Main/HUD/scorePanel".hide()
	$"/root/Main/ScoreReward".show()
	$"/root/Main/ScoreReward".play()
	$"Reward_Timer".start()

func _on_reward_timer_timeout() -> void:
	$"/root/Main/ScoreReward".hide()
	$"/root/Main/HUD/scorePanel".show()
	$"/root/Main/ScoreReward".stop()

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
		# print("Note: ", new_note)
		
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
	stop_music()
	set_level_score(level_paths[playing_level], current_score)
	playing_level = "None"
	# Show Score
	# print(current_score)
	$"/root/Main/HUD".go_to_score(current_score)
	current_score = 0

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

func _on_game_loop_timer_timeout() -> void:
	if playing == true:
		# step all notes forward
		for note_inst in ongoing_notes:
			note_inst.advance()
	# check if new notes need to be added
	if playing == true:
		check_current_cycle()
		# print(current_input)
	# play music?
	if (playing == true) and (cycle_num == 10):
		play_music()
		# print(cycle_num, "Playing Music")
	# if cycle_num % 10 == 0:
		# print("Tick")
	cycle_num += 1

func test():
	#print(level_names)
	pass

#Tutorial level
func show_tutorial_welcome():
	var overlay = CanvasLayer.new()
	overlay.layer = 5
	add_child(overlay)

	# Hide the guitar fretboard temporarily
	$"/root/Main/Strings".hide()

	# Reuse the original brown panel
	var panel = TextureRect.new()
	panel.texture = preload("res://assets/panel.png")
	panel.position = Vector2(0, 0)
	panel.size = Vector2(800, 600)
	overlay.add_child(panel)

	# Welcome title
	var title = Label.new()
	title.text = "Welcome to\nFreakyGuitar!"
	title.position = Vector2(175, 145)
	title.size = Vector2(450, 130)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 42)
	title.modulate = Color("#754521")
	panel.add_child(title)

	# Description
	var description = Label.new()
	description.text = "Play rhythm game\nusing your real guitar!"
	description.position = Vector2(175, 300)
	description.size = Vector2(450, 80)
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.add_theme_font_size_override("font_size", 24)
	panel.add_child(description)

	# Continue button
	var next_button = Button.new()
	next_button.text = "CONTINUE"
	next_button.position = Vector2(265, 400)
	next_button.size = Vector2(270, 60)
	next_button.add_theme_font_size_override("font_size", 26)

	# Brown and yellow button design
	var style = StyleBoxFlat.new()
	style.bg_color = Color("#FFC968")
	style.border_color = Color("#B77B42")
	style.set_border_width_all(5)
	style.set_corner_radius_all(5)

	next_button.add_theme_stylebox_override("normal", style)
	next_button.add_theme_color_override("font_color", Color("#92592D"))
	next_button.add_theme_color_override("font_hover_color", Color("#754521"))
	next_button.add_theme_color_override("font_pressed_color", Color("#754521"))

	var hover_style = style.duplicate()
	hover_style.bg_color = Color("#FFDB91")
	next_button.add_theme_stylebox_override("hover", hover_style)

	var pressed_style = style.duplicate()
	pressed_style.bg_color = Color("#E6AD50")
	next_button.add_theme_stylebox_override("pressed", pressed_style)

	# Bind Continue to the down arrow
	var down_key = InputEventKey.new()
	down_key.physical_keycode = KEY_DOWN

	var shortcut = Shortcut.new()
	shortcut.events = [down_key]
	next_button.shortcut = shortcut

	panel.add_child(next_button)

	# Keyboard instruction
	var hint = Label.new()
	hint.text = "Press the down arrow to continue"
	hint.position = Vector2(100, 510)
	hint.size = Vector2(600, 40)
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.add_theme_font_size_override("font_size", 20)
	overlay.add_child(hint)

	# Wait for mouse click or down arrow
	await next_button.pressed

	overlay.queue_free()
	$"/root/Main/Strings".show()
	

func show_tutorial_open_strings():
	$"/root/Main/Strings".show()

	var overlay = CanvasLayer.new()
	overlay.layer = 5
	add_child(overlay)

	# Highlight the six open-string circles
	var string_positions = [71, 169, 268, 366.5, 465.5, 563]

	for y in string_positions:
		var circle = Panel.new()
		circle.position = Vector2(46.5, y - 16)
		circle.size = Vector2(32, 32)

		var circle_style = StyleBoxFlat.new()
		circle_style.bg_color = Color("#00DCE8")
		circle_style.set_corner_radius_all(16)

		circle.add_theme_stylebox_override("panel", circle_style)
		circle.mouse_filter = Control.MOUSE_FILTER_IGNORE
		overlay.add_child(circle)

	# Label the first column
	var heading = Label.new()
	heading.text = "Open String"
	heading.position = Vector2(0, 5)
	heading.size = Vector2(125, 35)
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 18)
	heading.modulate = Color("#FFC968")
	overlay.add_child(heading)

	# Brown instruction panel
	var panel = ColorRect.new()
	panel.position = Vector2(540, 100)
	panel.size = Vector2(246, 400)
	panel.color = Color("#D59C69")
	overlay.add_child(panel)

	var title = Label.new()
	title.text = "Open Strings"
	title.position = Vector2(0, 20)
	title.size = Vector2(246, 40)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	title.modulate = Color("#754521")
	panel.add_child(title)

	var description = Label.new()
	description.text = "Each row represents\none guitar string.\n\nThe first column\nmeans open strings.\n\nPluck without\npressing any fret."
	description.position = Vector2(10, 80)
	description.size = Vector2(226, 240)
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.add_theme_font_size_override("font_size", 20)
	panel.add_child(description)

	# Continue button
	var next_button = Button.new()
	next_button.text = "CONTINUE"
	next_button.position = Vector2(18, 325)
	next_button.size = Vector2(210, 55)
	next_button.add_theme_font_size_override("font_size", 24)

	var style = StyleBoxFlat.new()
	style.bg_color = Color("#FFC968")
	style.border_color = Color("#B77B42")
	style.set_border_width_all(4)
	style.set_corner_radius_all(4)

	next_button.add_theme_stylebox_override("normal", style)
	next_button.add_theme_stylebox_override("hover", style)
	next_button.add_theme_stylebox_override("pressed", style)
	next_button.add_theme_color_override("font_color", Color("#92592D"))
	panel.add_child(next_button)

	# Prevent the previous down arrow press from skipping this page
	await get_tree().process_frame
	while Input.is_action_pressed("down"):
		await get_tree().process_frame

	# Bind down arrow
	var down_key = InputEventKey.new()
	down_key.physical_keycode = KEY_DOWN

	var shortcut = Shortcut.new()
	shortcut.events = [down_key]
	next_button.shortcut = shortcut

	await next_button.pressed
	overlay.queue_free()

func show_tutorial_frets():
	var overlay = CanvasLayer.new()
	overlay.layer = 5
	add_child(overlay)

	# Fretboard coordinates
	var fret_positions = [197, 332, 467]
	var string_positions = [71, 169, 268, 366.5, 465.5, 563]

	# Highlight fret 1, 2 and 3
	for x in fret_positions:
		for y in string_positions:
			var circle = Panel.new()
			circle.position = Vector2(x - 16, y - 16)
			circle.size = Vector2(32, 32)

			var circle_style = StyleBoxFlat.new()
			circle_style.bg_color = Color("#00DCE8")
			circle_style.set_corner_radius_all(16)

			circle.add_theme_stylebox_override("panel", circle_style)
			circle.mouse_filter = Control.MOUSE_FILTER_IGNORE
			overlay.add_child(circle)

	# Create the three fret labels
	for i in range(3):
		var heading_bg = ColorRect.new()
		heading_bg.position = Vector2(fret_positions[i] - 59.5, 5)
		heading_bg.size = Vector2(119, 33)
		heading_bg.color = Color("#D59C69")
		overlay.add_child(heading_bg)

		var heading = Label.new()
		heading.text = "Fret " + str(i + 1)
		heading.position = Vector2(fret_positions[i] - 59.5, 5)
		heading.size = Vector2(119, 33)
		heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		heading.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		heading.add_theme_font_size_override("font_size", 18)
		heading.modulate = Color("#754521")
		overlay.add_child(heading)

	# Brown instruction panel
	var panel = ColorRect.new()
	panel.position = Vector2(540, 100)
	panel.size = Vector2(246, 400)
	panel.color = Color("#D59C69")
	overlay.add_child(panel)

	# Panel title
	var title = Label.new()
	title.text = "Fret Positions"
	title.position = Vector2(0, 20)
	title.size = Vector2(246, 40)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	title.modulate = Color("#754521")
	panel.add_child(title)

	# Instructions
	var description = Label.new()
	description.text = "The next three\ncolumns represent\nfrets 1, 2 and 3.\n\nPress the indicated\nfret on the correct\nstring, then pluck."
	description.position = Vector2(10, 80)
	description.size = Vector2(226, 240)
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.add_theme_font_size_override("font_size", 20)
	panel.add_child(description)

	# Continue button
	var next_button = Button.new()
	next_button.text = "CONTINUE"
	next_button.position = Vector2(18, 325)
	next_button.size = Vector2(210, 55)
	next_button.add_theme_font_size_override("font_size", 24)

	var style = StyleBoxFlat.new()
	style.bg_color = Color("#FFC968")
	style.border_color = Color("#B77B42")
	style.set_border_width_all(4)
	style.set_corner_radius_all(4)

	next_button.add_theme_stylebox_override("normal", style)
	next_button.add_theme_stylebox_override("hover", style)
	next_button.add_theme_stylebox_override("pressed", style)
	next_button.add_theme_color_override("font_color", Color("#92592D"))
	panel.add_child(next_button)

	# Wait for the previous down arrow to be released
	await get_tree().process_frame
	while Input.is_action_pressed("down"):
		await get_tree().process_frame

	# Bind the down arrow
	var down_key = InputEventKey.new()
	down_key.physical_keycode = KEY_DOWN

	var shortcut = Shortcut.new()
	shortcut.events = [down_key]
	next_button.shortcut = shortcut

	await next_button.pressed
	overlay.queue_free()

func show_tutorial_timing():
	var overlay = CanvasLayer.new()
	overlay.layer = 5
	add_child(overlay)

	# Label all four columns
	var positions = [62.5, 197, 332, 467]
	var names = ["Open String", "Fret 1", "Fret 2", "Fret 3"]

	for i in range(4):
		var heading_bg = ColorRect.new()
		heading_bg.position = Vector2(positions[i] - 59.5, 5)
		heading_bg.size = Vector2(119, 33)
		heading_bg.color = Color("#D59C69")
		overlay.add_child(heading_bg)

		var heading = Label.new()
		heading.text = names[i]
		heading.position = Vector2(positions[i] - 59.5, 5)
		heading.size = Vector2(119, 33)
		heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		heading.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		heading.add_theme_font_size_override("font_size", 17)
		heading.modulate = Color("#754521")
		overlay.add_child(heading)

	# Brown instruction panel
	var panel = ColorRect.new()
	panel.position = Vector2(540, 100)
	panel.size = Vector2(246, 400)
	panel.color = Color("#D59C69")
	overlay.add_child(panel)

	# Title
	var title = Label.new()
	title.text = "Note Timing"
	title.position = Vector2(0, 20)
	title.size = Vector2(246, 40)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	title.modulate = Color("#754521")
	panel.add_child(title)

	# Instructions
	var description = Label.new()
	description.text = "Watch the circle\nas it shrinks.\n\nWhen the circle\nis completely filled,\npluck the string!"
	description.position = Vector2(10, 80)
	description.size = Vector2(226, 220)
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.add_theme_font_size_override("font_size", 20)
	panel.add_child(description)

	# Timing indicator
	var status = Label.new()
	status.text = "GET READY..."
	status.position = Vector2(0, 255)
	status.size = Vector2(246, 55)
	status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	status.add_theme_font_size_override("font_size", 26)
	status.modulate = Color("#754521")
	panel.add_child(status)

	# Use the original note scene
	var demo_note = note_scene.instantiate()
	overlay.add_child(demo_note)
	demo_note.set_type("3_2", false)

	var sprite = demo_note.get_node("AnimatedSprite2D")

	# Demonstrate the original note animation once
	sprite.stop()
	sprite.set_frame(0)

	var demo_tween = overlay.create_tween()

	for frame_index in range(8):
		demo_tween.tween_callback(
			sprite.set_frame.bind(frame_index)
		)

		if frame_index == 7:
			demo_tween.tween_callback(
				status.set_text.bind("PLAY!")
			)
		else:
			demo_tween.tween_interval(0.1)
	
	# Continue button
	var next_button = Button.new()
	next_button.text = "CONTINUE"
	next_button.position = Vector2(18, 325)
	next_button.size = Vector2(210, 55)
	next_button.add_theme_font_size_override("font_size", 24)

	var style = StyleBoxFlat.new()
	style.bg_color = Color("#FFC968")
	style.border_color = Color("#B77B42")
	style.set_border_width_all(4)
	style.set_corner_radius_all(4)

	next_button.add_theme_stylebox_override("normal", style)
	next_button.add_theme_stylebox_override("hover", style)
	next_button.add_theme_stylebox_override("pressed", style)
	next_button.add_theme_color_override("font_color", Color("#92592D"))
	panel.add_child(next_button)

	# Wait for the previous down arrow to be released
	await get_tree().process_frame
	while Input.is_action_pressed("down"):
		await get_tree().process_frame

	# Bind the down arrow
	var down_key = InputEventKey.new()
	down_key.physical_keycode = KEY_DOWN

	var shortcut = Shortcut.new()
	shortcut.events = [down_key]
	next_button.shortcut = shortcut

	await next_button.pressed

	demo_tween.kill()
	overlay.queue_free()
