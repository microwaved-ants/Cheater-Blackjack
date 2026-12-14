extends Node2D
var page = 1
@onready var animated_sprite_2d: AnimatedSprite2D = %AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_2d.modulate.a = 0
	var tween = get_tree().create_tween()
	tween.tween_property(animated_sprite_2d,"modulate:a",1,0.5).set_trans(Tween.TRANS_CIRC)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	page += 1
	change_page(page)
	if page > 10:
		var tween2 = get_tree().create_tween()
		tween2.tween_property(animated_sprite_2d,"modulate:a",0,0.5).set_trans(Tween.TRANS_CIRC)
		await get_tree().create_timer(0.5).timeout
		Global.is_tut_finished = true
		get_tree().change_scene_to_file("res://scenes/main.tscn")

func change_page(page_number):
	var tween = get_tree().create_tween()
	tween.tween_property(animated_sprite_2d,"modulate:a",0,0.5).set_trans(Tween.TRANS_CIRC)
	await get_tree().create_timer(0.5).timeout
	var tween2 = get_tree().create_tween()
	animated_sprite_2d.animation = str(page_number)
	tween2.tween_property(animated_sprite_2d,"modulate:a",1,0.5).set_trans(Tween.TRANS_CIRC)
