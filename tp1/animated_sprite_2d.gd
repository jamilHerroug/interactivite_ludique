extends AnimatedSprite2D

@onready var sprite = $AnimatedSprite2D

func _process(delta):
	if Input.is_action_just_pressed("start_action"): # ou "ui_accept"
		sprite.play("attaque")
		print("⚔️ Animation lancée !")
