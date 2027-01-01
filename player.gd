extends CharacterBody3D

var speed= 5.0

func _physics_process(delta):
	var direction= Vector3.ZERO

	if Input.is_physical_key_pressed(KEY_W):
		direction.z -= 1

	if Input.is_physical_key_pressed(KEY_S):
		direction.z += 1

	if Input.is_physical_key_pressed(KEY_A):
		direction.x -= 1

	if Input.is_physical_key_pressed(KEY_D):
		direction.x += 1

	direction = direction.normalized()

	# Movement tutorial: https://www.youtube.com/watch?v=oP4KCPtbg3g
	# X moves sideways and Z moves forward or back.
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed

	if not is_on_floor():
		velocity.y -= 9.8 * delta

	move_and_slide()
