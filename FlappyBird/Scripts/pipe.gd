extends Node2D

@export var speed:float = 100


func _process(delta: float) -> void:
	position.x -= speed * delta
	if position.x > get_viewport_rect().size.x:
		queue_free()

func actionHit(body: Node2D) -> void:
	if body.name == "Bird":
		body.gameOver()

func _on_upper_pipe_body_entered(body: Node2D) -> void:
	actionHit(body)


func _on_bottom_pipe_body_entered(body: Node2D) -> void:
	actionHit(body)


func _on_point_body_entered(body: Node2D) -> void:
	body.scoreUp()
