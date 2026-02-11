extends Collectable

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer

func _on_collected() -> void:
	queue_free()

func popup():
	global_position.y -= 16
	active = false
	animation_player.play("popup")
	timer.start()

func _on_timer_timeout() -> void:
	active = true
