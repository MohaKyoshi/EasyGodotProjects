extends Panel

var viewportSize


func _ready() -> void:
	viewportSize = get_viewport_rect().size
	
	get_node("black").size.x = viewportSize.x / 2.8
	get_node("black").size.y = viewportSize.y
	
	get_node("black2").size.x = viewportSize.x / 2.8
	get_node("black2").size.y = viewportSize.y
	
	get_node("black2").position.x = viewportSize.x
	
	get_node("black2").set_pivot_offset(Vector2(0, get_node("black2").size.y / 2))
	
	get_node("black2").rotation = deg_to_rad(180)
	
