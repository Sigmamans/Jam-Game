extends CharacterBody3D

var mouseSensitivity = 0.006

var rot_x = 0
var rot_y = 0

var gravity = -0.08

var jump = 2

var speed = 9.8

var direction:Vector3

var virticle = Vector3()

func _physics_process(_delta: float) -> void:
	direction = Vector3.ZERO
	direction += (transform.basis.z) * (int(Input.is_action_pressed("Backward")) - int(Input.is_action_pressed("Forward")))
	direction += (transform.basis.x) * (int(Input.is_action_pressed("Right")) - int(Input.is_action_pressed("Left")))
	direction += (Vector3.UP) * (int(Input.is_action_pressed("Jump")) - int(Input.is_action_pressed("Down")))
	
	if Input.is_action_just_pressed("Jump"):
		virticle = Vector3(0,jump,0)
	else:
		virticle.y += gravity
		virticle.y = clamp(virticle.y,gravity*10,jump)
	
	velocity = Vector3(direction.normalized().x, virticle.y ,direction.normalized().z) * speed
	
	move_and_slide()

func _input(event):
	if event is InputEventMouseMotion:
		rot_x -= event.screen_relative.x * mouseSensitivity
		rot_y -= event.screen_relative.y * mouseSensitivity
		rot_y = clamp(rot_y, -1.57, 1.57) #stinky radians
		transform.basis = Basis() # reset rotation
		rotate_object_local(Vector3(0, 1, 0), rot_x) # first rotate in Y
		rotate_object_local(Vector3(1, 0, 0), rot_y) # then rotate in X
