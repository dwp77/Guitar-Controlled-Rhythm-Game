extends CanvasLayer

var playing = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	go_to_menu()
	hide_level()
	playing = false

func hide_level():
	$"Strings".hide()

func go_to_menu():
	$"bg".show()
	$"Panel".show()
	$"Arrow_left".show()
	$"Arrow_right".show()
	$"Arrow_play".show()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
