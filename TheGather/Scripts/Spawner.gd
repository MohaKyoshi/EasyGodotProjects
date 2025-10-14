extends Node2D

var viewPortSize
var typeSpawn = 0

func _ready() -> void:
	viewPortSize = get_viewport_rect().size


func _on_spawn_time_timeout() -> void:
	var pathTexture:String
	var Scene: PackedScene
	typeSpawn = randi() % 3
	
	match typeSpawn:
		0:#Apple
			pathTexture = "res://TheGather/Textures/Apples/apple" + str(randi_range(1,2)) + ".png"
			Scene = load("res://TheGather/GameObjects/apple.tscn")
		1:#Leaves
			pathTexture = "res://TheGather/Textures/Leaves/leave" + str(randi_range(1,3)) + ".png"
			Scene = load("res://TheGather/GameObjects/leaves.tscn")
		2:#Bomb
			pathTexture = "res://TheGather/Textures/bomb.png"
			Scene = load("res://TheGather/GameObjects/bomb.tscn")
	
	var ItemObj = Scene.instantiate()
	ItemObj.get_node("Sprite2D").texture = load(pathTexture)
	
	ItemObj.position.y = -200
	ItemObj.position.x = randi_range(200, (viewPortSize.x - 200))
	ItemObj.rotation = randi() % 360
	
	match typeSpawn:
		0:#Apple
			$".".add_child(ItemObj)
		1:#Leave
			$"../EnviromentSpawner".add_child(ItemObj)
		2:#Bomb
			$"../BombSpawner".add_child(ItemObj)
