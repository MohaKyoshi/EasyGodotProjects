extends Node2D

var viewportSize

func _ready() -> void:
	viewportSize = get_viewport_rect().size



func _on_spawn_time_timeout() -> void:
	var pipeScene:PackedScene = load("res://FlappyBird/pipe.tscn")
	var pipeObj = pipeScene.instantiate()
	
	pipeObj.position.x = viewportSize.x 
	pipeObj.position.y = randi_range(viewportSize.y / 2 - viewportSize.y / 4 , viewportSize.y / 2 + viewportSize.y / 4)
	
	add_child(pipeObj)
