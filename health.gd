extends Area2D

@onready var gamemanager: Node = %gamemanager

func _on_body_entered(body: Node2D) -> void:
	if (body.name == "Character"):
		gamemanager.add_health()
		queue_free()
		
		
