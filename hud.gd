extends CanvasLayer

var playing
var current_selected

signal pressedDown

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_selected = 0
	go_to_menu()

func go_to_level():
	playing = true
	hide_menu()
	show_level()

func go_to_menu():
	playing = false
	hide_level()
	show_menu()
	$"/root/Main/bg".show()
	$"/root/Main/Level_Manager".load_levels()
	text_update()

func go_to_score(score):
	hide_level()
	$"/root/Main/bg".show()
	$"Panel".show()
	$"Label".show()
	var format_string = ""
	if score == 0:
		format_string = """
		Your Score: %s/1000000
		
		Good Try!
		"""
	else:
		format_string = """
		Your Score: %s/1000000
		
		Good Job!
		"""
	var actual_string = format_string % [int(score)]
	$"Label".text = actual_string
	
	await pressedDown
	go_to_menu()

func hide_menu():
	$"Panel".hide()
	$"Arrow_left".hide()
	$"Arrow_right".hide()
	$"Arrow_play".hide()
	$"Label".hide()

func show_menu():
	$"Panel".show()
	$"Arrow_left".show()
	$"Arrow_right".show()
	$"Arrow_play".show()
	$"Label".show()

func hide_level():
	$"/root/Main/Strings".hide()
	$"scorePanel".hide()
	$"/root/Main/ScoreReward".hide()
	$"/root/Main/Level_Manager/Reward_Timer".stop()

func show_level():
	$"/root/Main/Strings".show()
	$"scorePanel".show()

func left():
	if playing == false:
		current_selected -= 1
		if current_selected == -1:
			current_selected = 10
		text_update()

func right():
	if playing == false:
		current_selected += 1
		if current_selected == 11:
			current_selected = 0
		text_update()

func reset_score():
	if playing == false:
		$"/root/Main/Level_Manager".set_level_score($"/root/Main/Level_Manager".level_paths[current_selected], 0)
		$"/root/Main/Level_Manager".load_levels()
		text_update()

func play():
	if playing == false:
		go_to_level()
		$"/root/Main/Level_Manager".play_level(current_selected)

func text_update():
	# Use current_selected and request info from level_manager
	var level_name = $"/root/Main/Level_Manager".get_lvl_name(current_selected)
	var level_diff = $"/root/Main/Level_Manager".get_lvl_diff(current_selected)
	var level_clear = $"/root/Main/Level_Manager".get_lvl_score(current_selected)
	
	var format_string = """
	Level Name: %s
	Level Difficulty: %s/5 Stars
	Best Score: ERROR/1000000
	
	
	(Use 'up arrow' to reset saved score)"""
	var actual_string = format_string % [level_name, level_diff] #, int(level_clear)]
	$"Label".text = actual_string

func _input(event):
	if event.is_action_pressed("left"):
		left()
	if event.is_action_pressed("right"):
		right()
	if event.is_action_pressed("down"):
		play()
		pressedDown.emit()
	if event.is_action_pressed("up"):
		reset_score()
