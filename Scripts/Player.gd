extends CharacterBody2D


const SPEED = 160.0
const JUMP_VELOCITY = -400.0

@onready var sprite: AnimatedSprite2D = $Sprite
@onready var game_manager: Node2D = $".."

var underwater:bool = false
var state:int = 0
var invulnerable:bool = false
var invulframes:int = 0
var star:bool = false
var starframes:int = 0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		$Sprite.animation = "jump"
		velocity += get_gravity() * delta
	else:
		$Sprite.animation = "idle"
	
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and (is_on_floor() and not underwater):
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		$Sprite.flip_h = direction == -1
		if $Sprite.animation != "jump" and not underwater:
			$Sprite.animation = "walk"
		velocity.x = direction * SPEED
	else:
		if $Sprite.animation != "jump" and $Sprite.animation != "swim":
			if underwater:
				$Sprite.animation = "idleswim"
			else:
				$Sprite.animation = "idle"
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func collect(type:BlockContents.CollectType):
	var types := BlockContents.CollectType
	if type == BlockContents.CollectType.STAR:
		powerup()
		starframes = 120
		return
	
	if type == types.COIN:
		game_manager.totalCoins += 1
		return
		
	var oldstate = state
	if state != 2:
		if type == types.FIREFLOWER:
			state = 2
		else:
			state = 1
		if oldstate != state:
			powerup()
			
func powerup():
	pass # Power Up Animation.
	
func hit():
	state = min(state - 1, 0)
