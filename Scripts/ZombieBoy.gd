extends KinematicBody2D

const SPEED = 150
const GRAVITY = 15
const FLOOR = Vector2(0, -1)

var velocity = Vector2()
var direction = 1

func _physics_process(_delta):
	velocity.x = SPEED * direction
	velocity.y += GRAVITY
	
	velocity = move_and_slide(velocity, FLOOR)
	
	$AnimatedSprite.play("Walk")
	$AnimatedSprite.flip_h = direction < 0
	
	if is_on_wall():
		_change_direction()
	elif $RayCast2D.is_colliding() == false:
		_change_direction()

func _change_direction():
	direction *= -1
	$RayCast2D.position.x *= -1
	velocity.x = SPEED * direction
