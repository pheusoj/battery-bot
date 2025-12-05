extends Node2D
@onready var transition : Node2D = $levelAnim

func _ready() -> void:
	transition.get_child(0).color.a = 255
	transition.get_child(1).play("fadeIn")
	await get_tree().create_timer(0.75).timeout
