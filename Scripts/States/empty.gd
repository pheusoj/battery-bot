extends State
class_name Empty

@export var player : CharacterBody2D
@export var area : Area2D
@export var sprite : AnimatedSprite2D
@onready var transition : Node2D = $"../../../levelAnim"
var speed = 150
var accel = 20
var deccel = 10
var jump = -370
var inRange = true
 
func Check_Door() -> bool:
	var checkArea = area.get_overlapping_bodies()
	for body in checkArea:
		if body.is_in_group("Machine"):
			if !body.empty:
				return true
	return false

func Enter():
	sprite.play("Idle")

func Physics_Update(_delta: float):
	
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
	
	if Input.is_action_just_pressed("up") and player.is_on_floor():
		if Check_Door():
			var level = str(player.get_parent().name)[-1]
			var num = str_to_var(level)
			num += 1
			level = str(num)
			transition.get_child(1).play("fadeOut")
			await get_tree().create_timer(0.75).timeout
			get_tree().change_scene_to_file("res://Scenes/Levels/level_" + level + ".tscn")
		else:
			player.velocity.y = jump
	
	if Input.is_action_just_pressed("I"):
		Transitioned.emit(self, "Carry")
	
	if Input.is_action_just_pressed("O") and player.is_on_floor():
		Transitioned.emit(self, "Drag")
