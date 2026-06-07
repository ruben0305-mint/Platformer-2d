extends KinematicBody2D

var speed = 200
var jump_speed = 500
var gravity = 15

var velocity = Vector2()
var hp = 100

# Mouvements

func _physics_process(_delta):
	velocity.x = (int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))) * speed
	
	velocity.y += gravity
	velocity = move_and_slide(velocity, Vector2(0, -1))
	if is_on_floor() and Input.is_action_pressed("jump"):
		velocity.y = -jump_speed

# Animations, animation d'attaque, mort et rotations du Sprite

	if Input.is_action_pressed("right") and is_on_floor():
		$Sprite.flip_h = false
		$Sprite.play("Run")
	elif Input.is_action_pressed("left") and is_on_floor():
		$Sprite.flip_h = true
		$Sprite.play("Run")
	elif Input.is_action_pressed("jump"):
		$Sprite.play("Jump")
	elif Input.is_action_pressed("attack"):
		$Sprite.play("Attack")
	elif is_on_floor():
		$Sprite.play("Idle")

# Bouton Sucide

	if Input.is_action_just_pressed("hp_deleter"):
		hp -= 10



	if get_slide_count() > 0:
		for i in (get_slide_count()):
			if "MiniZombiesBoy" in get_slide_collision(i).collider.name:
				velocity.y = 300
				hp -= 10

# Mort de chute
	if position.y > 3000:
		hp -= 100
