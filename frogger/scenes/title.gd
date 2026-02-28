extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.complete_time == 9999:
		$Label2.text = "Fastest completion time: --"
	else:
		$Label2.text = "Fastest completion time: %d" % Global.complete_time

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("confirm"):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
