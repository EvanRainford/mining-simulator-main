extends CharacterBody3D

var speed = 5.0

func _physics_process(delta):
	var x_move=0.0
	var z_move = 0.0
	if Input.is_physical_key_pressed(KEY_A):
		x_move = x_move-1
		
	if Input.is_physical_key_pressed(KEY_D):
		x_move += 1
	if Input.is_physical_key_pressed(KEY_W):
		z_move -= 1
	if Input.is_physical_key_pressed(KEY_S):
		z_move += 1
	var direction = Vector3(x_move, 0, z_move).normalized()

	# Movement tutorial: https://www.youtube.com/watch?v=oP4KCPtbg3g
	# x/z movement
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed

	if not is_on_floor():
		velocity.y -= 9.8 * delta

	move_and_slide()
