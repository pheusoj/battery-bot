extends State
class_name Stun

@export var player : CharacterBody2D

func Enter():
	print("stun")
	if player.is_on_floor():
		pass

func Physics_Update(_delta: float):
	if player.is_on_floor():
		Transitioned.emit(self, "Empty")
	elif !player.is_on_floor():
		player.velocity.x = 0
