extends Area2D
class_name note

var current_cycle = 0
var note_type

# Hardcoded Cycle Limit
var last_cycle = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_cycle = 0
	$"AnimatedSprite2D".hide()

func set_type(note_ty, ind):
	note_type = note_ty
	if ind == true:
		$"AnimatedSprite2D".animation = "indicate"
		$"AnimatedSprite2D".set_frame(0)
		$"OneCycle".start()
	else:
		$"AnimatedSprite2D".animation = "instruction"
		$"AnimatedSprite2D".set_frame(current_cycle)
	if note_type == "END":
		$"AnimatedSprite2D".hide()
	else:
		$"AnimatedSprite2D".show()
		# Set Location!
		var string = int(note_type[0])
		var fret = int(note_type[2])
		
		if string == 6:
			position.y = 71
		elif string == 5:
			position.y = 169
		elif string == 4:
			position.y = 268
		elif string == 3:
			position.y = 366.5
		elif string == 2:
			position.y = 465.5
		elif string == 1:
			position.y = 563
		
		if fret == 1:
			position.x = 62.5
		elif fret == 2:
			position.x = 197
		elif fret == 3:
			position.x = 332
		elif fret == 4:
			position.x = 467


func advance():
	if note_type != "END":
		$"AnimatedSprite2D".set_frame(current_cycle)
	if current_cycle == last_cycle:
		finish()
	else:
		current_cycle += 1
		# Advance Animation

func finish():
	var index = 0 # Figure out a way to find where it is in Level_Manager.ongoing_notes?
	# Or is leaving it at 0 fine, because the oldest note will always be there?
	$"/root/Main/Level_Manager".check_scored(note_type, index)
	queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_one_cycle_timeout() -> void:
	queue_free()
