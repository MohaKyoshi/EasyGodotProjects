extends Area2D

@onready var anim = $AnimatedSprite2D

var movementSpeed:float = 0

var rotationLimit:float = 90
var rotationSpeed:float = 5

@export var dispawnTrigger:bool = false

@export var DistanceArea: int = 200

@onready var screenSize

signal antsDead


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play("AntmovementAnimation")
	movementSpeed = randf_range(200,500)
	
	screenSize = get_viewport_rect().size	




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += Vector2.from_angle(rotation) * movementSpeed * delta
	$AnimatedSprite2D.speed_scale = movementSpeed / 100
	
	if position.x > DistanceArea && position.x < screenSize.x - DistanceArea \
	&& position.y > DistanceArea && position.y < screenSize.y - DistanceArea:
		dispawnTrigger = true
		if rotation < rotationLimit:
			rotation += rotationSpeed * delta
		elif rotation > rotationLimit * -1: 
			rotation -= rotationSpeed * delta
		
	if dispawnTrigger == true:
		if position.x < -DistanceArea || position.x > screenSize.x + DistanceArea \
		|| position.y < -DistanceArea || position.y > screenSize.y + DistanceArea:
			queue_free()
	



func _on_rotation_time_timeout() -> void:
	if rotation <= 0:
		rotationSpeed = randf_range(0, 5)
	else:
		rotationSpeed = randf_range(0, -5)


func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton && event.pressed:
		queue_free()
		antsDead.emit()
