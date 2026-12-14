extends Area2D
@onready var knob_sprite: Sprite2D = %knob_sprite


@onready var raise_number: Label = %"raise number"

var raise_bust_line_amount = 1
var mouse_entered_in_sprite = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	raise_number.text = str(raise_bust_line_amount)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	raise_number.text = str(raise_bust_line_amount)
	knob_sprite.rotation_degrees = wrap(knob_sprite.rotation_degrees,40,150)
	var direction = Input.get_axis("scroll down","scroll up")
	if mouse_entered_in_sprite == true and Input.is_action_just_pressed("scroll down") or Input.is_action_just_pressed("scroll up") and mouse_entered_in_sprite == true:
		raise_bust_line_amount += 1
		knob_sprite.rotation_degrees += 10
	if raise_bust_line_amount > 11:
		raise_bust_line_amount = 0


func _on_mouse_entered() -> void:
	mouse_entered_in_sprite = true


func _on_mouse_exited() -> void:
	mouse_entered_in_sprite = false


func _on_timer_timeout() -> void:
	pass # Replace with function body.
