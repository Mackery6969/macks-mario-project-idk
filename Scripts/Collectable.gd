class_name Collectable
extends Area2D

signal collected

@export var type:BlockContents.CollectType

var active = true

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and active:
		active = false
		body.collect(type)
		emit_signal("collected")
