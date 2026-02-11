extends Collectable

const SPEED = 60.0
const GRAVITY = 980.0

var dir: int = 1
var velocity: Vector2 = Vector2.ZERO

@onready var wall_ray: RayCast2D = $WallRay
@onready var floor_ray: RayCast2D = $FloorRay
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer

func _physics_process(delta: float) -> void:
	if not active:
		return
	
	# Apply gravity
	velocity.y += GRAVITY * delta

	global_position.y += velocity.y * delta

	if floor_ray.is_colliding():
		velocity.y = 0
		global_position.y = floor_ray.get_collision_point().y - 8

	wall_ray.target_position.x = dir * 10

	if wall_ray.is_colliding():
		dir = -dir

	global_position.x += dir * SPEED * delta

func _on_collected() -> void:
	queue_free()

func popup():
	global_position.y -= 16
	active = false
	animation_player.play("popup")
	timer.start()

func _on_timer_timeout() -> void:
	active = true
