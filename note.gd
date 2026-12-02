extends Area2D
class_name note

var current_cycle
var note_type

# Hardcoded Cycle Limit
var last_cycle = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_cycle = 0

func set_type(note_ty):
	note_type = note_ty

func advance():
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
