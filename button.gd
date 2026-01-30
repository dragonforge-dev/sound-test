extends Button

@export var player: AudioStreamPlayer


func _ready() -> void:
	pressed.connect(_on_pressed)


func _on_pressed() -> void:
	if player.playing:
		player.stop()
		text = "Play %s Bus" % player.name
	else:
		player.play()
		text = "Stop %s Bus" % player.name
