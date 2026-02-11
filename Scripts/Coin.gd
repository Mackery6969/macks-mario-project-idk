extends Collectable

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer

func _on_collected() -> void:
	animation_player.play("collect")
	timer.start()

func _on_timer_timeout() -> void:
	queue_free()
