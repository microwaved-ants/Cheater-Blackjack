extends Node2D

@onready var start: Button = %start
@onready var shuffle: AudioStreamPlayer = %shuffle

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.bust_line = 21
	Global.end_transition = false
	var tween = get_tree().create_tween()
	tween.tween_property(start,"global_position:y",200,0.5).set_trans(Tween.TRANS_CUBIC)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	shuffle.pitch_scale = randf_range(0.9,1.1)
	shuffle.play()
	var tween = get_tree().create_tween()
	tween.tween_property(start,"global_position:y",-150,0.5).set_trans(Tween.TRANS_CUBIC)
	await get_tree().create_timer(0.5).timeout
	if Global.is_tut_finished == false:
		get_tree().change_scene_to_file("res://scenes/tutorial.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/main.tscn")
	
