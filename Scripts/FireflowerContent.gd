class_name FireFlowerContent
extends BlockContent

@export var mushroomScene:PackedScene
@export var flowerScene:PackedScene

func spawn(parent: Node, position: Vector2, player:CharacterBody2D):
	var spawnFlower:bool = player.state != 0
	
	if mushroomScene == null or flowerScene == null:
		return
	
	var spawnee:PackedScene
	if spawnFlower:
		spawnee = flowerScene
	else:
		spawnee = mushroomScene
	
	var instance = spawnee.instantiate()
	instance.global_position = position
	parent.add_child(instance)
	instance._on_collected()
	
	instance.popup()
