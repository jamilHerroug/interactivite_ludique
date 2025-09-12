extends AudioStreamPlayer2D

# référence au lecteur audio
@onready var audio_player = $AudioStreamPlayer

# touche déclencheur
var start_key = KEY_SPACE

func _input(event):
	if event is InputEventKey and event.pressed:
		if event.keycode == start_key:
			play_sound()

func play_sound():
	if audio_player.playing:
		audio_player.stop()  # remet à zéro si déjà en cours
	audio_player.play()
	print("🎵 Son lancé !")
