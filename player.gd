extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var youdied: Label = $CanvasLayer/Control/Label
@onready var deathSFX: AudioStreamPlayer2D = $DeathSFX
@onready var deathMusic: AudioStreamPlayer2D = $PostDeathMusic
@onready var bgMusic: AudioStreamPlayer2D = $BGMusic
@onready var red: ColorRect = $CanvasLayer/Control/ColorRect
@onready var wonText: Label = $Win/Control/Label
@onready var green: ColorRect = $Win/Control/ColorRect
@onready var restartButt: Button = $Win/Control/Button
@onready var winSFX: AudioStreamPlayer2D = $WinSFX

const SPEED = 200.0
const JUMP_VELOCITY = -450.0
var movement_enabled = true

func _physics_process(delta: float) -> void:
	if movement_enabled:
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta

		# Handle jump. 
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := Input.get_axis("left", "right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			
		if direction < 0:
			animated_sprite.flip_h = true
		elif direction > 0:
			animated_sprite.flip_h = false
			
		if velocity.x > 0.2:
			animated_sprite.play("moving")
		elif velocity.x < -0.2:
			animated_sprite.play("moving")
		else:
			animated_sprite.play("idle")

		move_and_slide()
	
var starting_position: Vector2
func _ready() -> void:
	starting_position = position
	restartButt.pressed.connect(_on_restart_button_pressed)

func die() -> void:
	print_debug("died")
	
	movement_enabled = false
	youdied.show()
	animated_sprite.stop()
	deathSFX.play()
	deathMusic.play()
	bgMusic.stop()
	red.show()
	
	await get_tree().create_timer(5).timeout
	
	deathMusic.stop()
	bgMusic.play()
	youdied.hide()
	red.hide()
	position = starting_position
	movement_enabled = true

func win() -> void:
	wonText.show()
	movement_enabled = false
	green.show()
	restartButt.show()
	winSFX.play()

func _on_restart_button_pressed() -> void:
	wonText.hide()
	movement_enabled = true
	green.hide()
	restartButt.hide()
	position = starting_position
