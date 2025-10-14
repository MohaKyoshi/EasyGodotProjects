extends CharacterBody2D

@export var flyForce:int = 200
@export var gravityForce:float = 1000
@export var max_speed:float = 800
@export var angle:float = 45
@export var RotationSpeed:float = 2

@export var score:int = 0

var viewportSize

@export var dead:bool = false

signal GameOverSignal

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	viewportSize = get_viewport().size
	position.x = viewportSize.x / 2
	position.y = viewportSize.y / 2
	

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dead == false:
		velocity.y += gravityForce * delta
		
		if velocity.y > max_speed:
			velocity.y = max_speed

		rotation += RotationSpeed * delta
		
		if rotation_degrees > angle:
			rotation_degrees = angle
			get_node("Spriteimage").texture = load("res://FlappyBird/Texture/Bird/yellowbird-downflap.png")
		elif rotation_degrees < -angle:
			rotation_degrees = -angle
			get_node("Spriteimage").texture = load("res://FlappyBird/Texture/Bird/yellowbird-upflap.png")
		elif rotation_degrees < 15 && rotation_degrees > -15:
			get_node("Spriteimage").texture = load("res://FlappyBird/Texture/Bird/yellowbird-midflap.png")

		
		if Input.is_action_just_pressed("Jump"):
			velocity.y = -flyForce
			rotation = -RotationSpeed * angle * delta
		
		move_and_slide()
		
		if position.y > viewportSize.y || position.y < 0:
			gameOver()
	
func gameOver() -> void:
	GameOverSignal.emit()
	dead = true
	
func scoreUp() -> void:
	score += 1
	$"../panelscore/score".text = str(score)
