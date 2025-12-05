extends RigidBody2D
@onready var player : CharacterBody2D = $"../Player"
@onready var level : Node2D = self.get_parent()
@export var areaTop : Area2D
@export var areaLeft : Area2D
@export var areaRight : Area2D
var groundedLeft = true
var groundedRight = true
var grounded = true
var onTop = false
var checkArea

func Check_Area(area: Area2D, target: String) -> bool:
	checkArea = area.get_overlapping_bodies()
	for body in checkArea:
		if body.is_in_group(target):
			return true
	return false

func _physics_process(_delta: float) -> void:
	onTop = Check_Area(areaTop, "Player")
	groundedLeft = Check_Area(areaLeft, "Ground")
	groundedRight = Check_Area(areaRight, "Ground")
	
	
	if groundedRight or groundedLeft:
		grounded = true
	else:
		grounded = false
