extends Area2D

func _ready() -> void:
	self.body_entered.connect(_on_body_entered)

func _on_body_entered(body: CharacterBody2D) -> void:
	print_debug("Body entered")
	
	if body.name == "Player":
		body.win()
