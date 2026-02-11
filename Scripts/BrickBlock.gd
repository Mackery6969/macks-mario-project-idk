extends StaticBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var deletion_timer: Timer = $DeletionTimer
@export var emptyblock:PackedScene
@export var contents:BlockContent = null

var destroy = true
var hitted = false
var active:bool = true
var player:CharacterBody2D

func _ready():
	destroy = !contents

func hit():
	if not destroy:
		if $AnimationPlayer.current_animation != "bump":
			active = false
			$AnimationPlayer.play("bump")
			deletion_timer.start()
			spawn_contents()
			hitted = true
	else:
		queue_free()

func bump():
	if $AnimationPlayer.current_animation != "bump":
		$AnimationPlayer.play("bump")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and active:
		player = body
		if body.state != 0 or not destroy:
			hit()
		else:
			bump()

func _on_deletion_timer_timeout() -> void:
	var block = emptyblock.instantiate()
	
	block.global_position = global_position
	block.rotation = rotation
	block.scale = global_scale
	
	get_parent().add_child(block)
	
	queue_free()

func spawn_contents():
	contents.spawn(get_parent(), global_position, player)
