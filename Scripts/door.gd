extends Node2D
@export var area: Area2D
@export var batteryPoint : Marker2D
var checkArea
var empty = true
var input : RigidBody2D


func Check_Area(target: String) -> RigidBody2D:
	checkArea = area.get_overlapping_bodies()
	for body in checkArea:
		if body.is_in_group(target):
			print("battery")
			return body
	return null

func _physics_process(_delta: float) -> void:
	if empty:
		input = Check_Area("Battery")
	
	if input:
		input.reparent(batteryPoint)
		input.position = batteryPoint.position
		input.rotation = 0
		input.freeze = true
		empty = false
	else:
		empty = true
	
