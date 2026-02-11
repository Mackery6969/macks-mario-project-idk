class_name CoinContent
extends BlockContent

func spawn(parent: Node, position: Vector2, _player:CharacterBody2D):
	if spawn_scene == null:
		return

	var instance = spawn_scene.instantiate()
	instance.global_position = position
	parent.add_child(instance)
	instance._on_collected()
