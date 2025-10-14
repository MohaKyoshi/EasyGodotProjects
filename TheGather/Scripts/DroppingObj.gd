extends RigidBody2D

var viewportSize


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	viewportSize = get_viewport_rect().size


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.y > ( viewportSize.y + 100 ) || position.x > (viewportSize.x + 100) || position.x < -(viewportSize.x + 100) :
		queue_free()
