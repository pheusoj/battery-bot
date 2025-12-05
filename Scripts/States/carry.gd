extends State
class_name Carry

@export var player : CharacterBody2D
@export var area : Area2D
@export var grabPoint : Marker2D
var battery : RigidBody2D
var speed = 140
var accel = 15
var deccel = 10
var jump = -150
var empty = false
var floored

func Enter():
	if Check_Bodies():
		battery = Check_Bodies()
		battery.reparent(grabPoint)
		battery.position = grabPoint.position
		battery.rotation = 0
		battery.freeze = true

func Check_Bodies() -> RigidBody2D:
	var checkArea = area.get_overlapping_bodies()
	for body in checkArea:
		if body.is_in_group("Battery"):
			return body
		elif body.is_in_group("Machine"):
			if body.input:
				body.empty = true
				return body.input
	empty = true
	return null

func Physics_Update(_delta: float):
	if empty:
		Transitioned.emit(self, "Empty")
		empty = false
		return
	
	if Input.is_action_pressed("left"):
		player.velocity.x = move_toward(player.velocity.x, -speed, accel)
		if player.direction == 1:
			player.scale.x *= -1
			player.direction = -1
	elif Input.is_action_pressed("right"):
		player.velocity.x = move_toward(player.velocity.x, speed, accel)
		if player.direction == -1:
			player.scale.x *= -1
			player.direction = 1
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, deccel)
	
	if player.is_on_floor():
		floored = true
		if Input.is_action_just_pressed("up"):
			floored = false
			player.velocity.y = jump
	
	if Input.is_action_just_pressed("I"):
		battery.reparent(battery.level)
		battery.position = area.global_position + Vector2(0,-10)
		battery.freeze = false
		Transitioned.emit(self, "Empty")
		return
	
	if Input.is_action_just_pressed("O"):
		if battery:
			battery.reparent(battery.level)
			battery.freeze = false
			if floored:
				battery.apply_impulse(Vector2(500 * player.direction, -100))
			else:
				battery.apply_impulse(Vector2(100 * player.direction, -500))
			Transitioned.emit(self, "Empty")
