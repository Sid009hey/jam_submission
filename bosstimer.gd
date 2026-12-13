extends ProgressBar

func _ready() -> void:
	max_value = 60
	value = 60

func _process(delta: float) -> void:
#	print("tick")
	procmake(delta)
		
func reset_bar(val):
	value = val
	
func procmake(delta):	
	if value > 0:
		value -= delta
	else:
		print("boss are up!")
		print("timer out")
		get_tree().change_scene_to_file("res://blackscenes/bs_Timer.tscn")
		set_process(false)

		
