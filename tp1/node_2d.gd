extends Node2D
@onready var sprite1 = $sprite1
@onready var sprite2 = $sprite2
@onready var audio1 = $audio1
@onready var audio2 = $audio2
@onready var button1 = $button1
@onready var button2 = $button2
 
# Track playback states
var is_playing_1 := false
var is_playing_2 := false
 
func _ready():
	button1.pressed.connect(_on_button1_pressed)
	button2.pressed.connect(_on_button2_pressed)
 
func _on_button1_pressed():
	if is_playing_1:
		sprite1.stop()
		audio1.stop()
		button1.text = "Play 1"
	else:
		sprite1.play()
		audio1.play()
		button1.text = "Pause 1"
	is_playing_1 = !is_playing_1
 
func _on_button2_pressed():
	if is_playing_2:
		sprite2.stop()
		audio2.stop()
		button2.text = "Play 2"
	else:
		sprite2.play()
		audio2.play()
		button2.text = "Pause 2"
	is_playing_2 = !is_playing_2	


func _on_button_2_pressed() -> void:
	pass # Replace with function body.


func _on_button_1_pressed() -> void:
	pass # Replace with function body.
func _input(event):
	if event.is_pressed():
		if event.is_action_pressed("Rick"):
			_on_button1_pressed()
		elif event.is_action_pressed("Roll"):
			_on_button2_pressed()
