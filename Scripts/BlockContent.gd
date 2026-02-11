class_name BlockContent
extends Resource

@export var spawn_scene: PackedScene

func spawn(parent: Node, position: Vector2, _player:CharacterBody2D):
	if spawn_scene == null:
		return

	var instance = spawn_scene.instantiate()
	instance.global_position = position
	# parent.call_deferred(instance)
	parent.add_child(instance)
	
	instance.popup()
