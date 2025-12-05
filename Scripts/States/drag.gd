extends State
class_name Drag

@export var player : CharacterBody2D
@export var grabPoint : Marker2D
@export var area : Area2D
var box : RigidBody2D
var speed = 50
var empty = false

func Enter():
	if Check_Bodies():
		box = Check_Bodies()
		if box.onTop:
			empty = true
			return
		elif !box.grounded:
			empty = true
			return
		else:
			box.reparent(grabPoint)
			#box.position = grabPoint.position + Vector2(51 * player.scale.x, -1)
			box.add_collision_exception_with(player)
			box.freeze = true
			
			player.get_child(1).scale.x += 4
			player.get_child(1).position.x += 40 * player.scale.x
	else:
		empty = true
		return

func Check_Bodies() -> RigidBody2D:
	var checkArea = area.get_overlapping_bodies()
	for body in checkArea:
		if body.is_in_group("Box") and body is RigidBody2D:
			return body
	empty = true
	return null

func Let_Go(Transition : String):
	box.reparent(box.level)
	box.freeze = false
	Transitioned.emit(self, Transition)

func Physics_Update(_delta: float):
	if empty:
		Transitioned.emit(self, "Empty")
		empty = false
		return
	elif !Input.is_action_pressed("O") and (box.groundedLeft and box.groundedRight):
		Let_Go("Empty")
	elif box.grounded == false:
		Let_Go("Stun")
	else:
		if player.direction == 1:
			if !box.groundedLeft:
				Let_Go("Stun")
		else:
			if !box.groundedRight:
				Let_Go("Stun")
	
	if Input.is_action_pressed("left"):
		player.velocity.x = -speed
	elif Input.is_action_pressed("right"):
		player.velocity.x = speed
	else:
		player.velocity.x = 0

func Exit():
	if box and !empty:
		box.remove_collision_exception_with(player)
		player.get_child(1).scale.x -= 4
		player.get_child(1).position.x -= 40 * player.scale.x
		box = null
