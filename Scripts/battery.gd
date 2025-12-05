extends RigidBody2D
@onready var player : CharacterBody2D = $"../Player"
@onready var level : Node2D = self.get_parent()

func _ready() -> void:
	self.add_collision_exception_with(player)
