extends CharacterBody3D

var mouseSensitivity = 0.01

var rot_x = 0
var rot_y = 0

var speed = 20

var direction:Vector3

func _physics_process(_delta: float) -> void:
	direction = Vector3.ZERO
	direction += (transform.basis.z) * (int(Input.is_action_pressed("Backward")) - int(Input.is_action_pressed("Forward")))
	direction += (transform.basis.x) * (int(Input.is_action_pressed("Right")) - int(Input.is_action_pressed("Left")))
	direction += (Vector3.UP) * (int(Input.is_action_pressed("Jump")) - int(Input.is_action_pressed("Down")))
	velocity = direction.normalized() * speed
	move_and_slide()

func _input(event):
	if event is InputEventMouseMotion:
		rot_x -= event.screen_relative.x * mouseSensitivity
		rot_y -= event.screen_relative.y * mouseSensitivity
		rot_y = clamp(rot_y, -1.57, 1.57) #stinky radians
		transform.basis = Basis() # reset rotation
		rotate_object_local(Vector3(0, 1, 0), rot_x) # first rotate in Y
		rotate_object_local(Vector3(1, 0, 0), rot_y) # then rotate in X
