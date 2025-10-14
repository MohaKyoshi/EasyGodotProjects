extends Node2D

@onready var ScreenViewportSize

@export var offsetValue:int = 100

var ant:PackedScene = load("res://AntskillerProject/ant.tscn")

var score:int = 0

func _ready() -> void:
	ScreenViewportSize = get_viewport_rect().size	



func _on_time_spawn_timeout() -> void:
	var edge:int = randi() % 4
	
	var createAnt = ant.instantiate()
	
	
	match edge:
		0:
			# Top
			createAnt.position.y = - offsetValue
			createAnt.position.x = randf_range( ScreenViewportSize.x - (ScreenViewportSize.x * 25 / 100), ScreenViewportSize.x - (ScreenViewportSize.x - (ScreenViewportSize.x * 25 / 100)))
		1:
			# Bottom
			createAnt.position.y = ScreenViewportSize.y + offsetValue
			createAnt.position.x = randf_range( ScreenViewportSize.x - (ScreenViewportSize.x * 25 / 100), ScreenViewportSize.x - (ScreenViewportSize.x - (ScreenViewportSize.x * 25 / 100)))
		2:
			# Right
			createAnt.position.y = randf_range( ScreenViewportSize.y - (ScreenViewportSize.y * 25 / 100), ScreenViewportSize.y - (ScreenViewportSize.y - (ScreenViewportSize.y * 25 / 100)))
			createAnt.position.x = ScreenViewportSize.x + offsetValue
		3:
			# Left
			createAnt.position.y = randf_range( ScreenViewportSize.y - (ScreenViewportSize.y * 25 / 100), ScreenViewportSize.y - (ScreenViewportSize.y - (ScreenViewportSize.y * 25 / 100)))
			createAnt.position.x = - offsetValue

	createAnt.rotation = (( ScreenViewportSize / 2 ) - createAnt.position).angle()
	# ant.antsDead.connect(_on_ant_ants_dead)
	createAnt.antsDead.connect(self._on_ant_ants_dead)
	$AntsContainer.add_child(createAnt)



func _on_ant_ants_dead() -> void:
	score += 1
	$Score/scoreValue.text = str(score)
