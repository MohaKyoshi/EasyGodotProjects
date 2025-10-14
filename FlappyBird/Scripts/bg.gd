extends Panel

var viewportSize
@export var typebg:int = 1


func _ready() -> void:
	viewportSize = get_viewport_rect().size
	size.y = viewportSize.y
	size.x = viewportSize.x
	if typebg == 1:
		get_node("TextureRect").size.y = size.y
	else:
		$"../bg2/Button".position = $"../bg2/gameoverImage".position
		$"../bg2/Button".position.y += 50


func _on_bird_game_over_signal() -> void:
	if typebg != 1:
		visible = true
