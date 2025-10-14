extends CharacterBody2D

@export var MovementSpeed:int = 500
var viewPortSize
var score:int = 0

func _ready() -> void:
	viewPortSize = get_viewport_rect().size
	position.y = viewPortSize.y - (viewPortSize.x / 10)
	position.x = viewPortSize.x / 2


func _process(delta: float) -> void:
	var direction = Input.get_axis("Left","Right")
	velocity.x = direction * MovementSpeed * (delta * 100)
	move_and_slide()
	
	if position.x > (viewPortSize.x + 200):
		position.x = -100
	elif position.x < -200:
		position.x = viewPortSize.x + 100


func _on_static_body_2d_body_entered(body: Node2D) -> void:
	if body.get_parent().name == "appleSpawner":
		body.queue_free()
		score += 1
		$"../UI/Label".text = str(score)
	elif body.get_parent().name == "BombSpawner":
		body.queue_free()
		score = 0
		$"../UI/Label".text = str(score)
	else:
		body.queue_free()
	
