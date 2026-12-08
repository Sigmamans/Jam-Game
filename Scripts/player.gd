extends CharacterBody3D

@onready var fist = $Camera3D/Punch/CollisionShape3D
@export var punchForce:float = 20

var direction:Vector3
var facing:Vector3
@onready var camera:Camera3D = $Camera3D
var inputDirection:Vector3

@export var acceleration:Vector3
@export var accelerationSpeed:float = 40

@export var jumpForce:float = 5

@export var friction:float = 0.9
@export var gravity:Vector3 = Vector3(0, -10, 0)

func _physics_process(delta: float) -> void:
	acceleration = Vector3.ZERO
	direction = Vector3.ZERO
	inputDirection.z = (int(Input.is_action_pressed("moveBackward")) - int(Input.is_action_pressed("moveForward")))
	inputDirection.y = (int(Input.is_action_pressed("moveUp")) - int(Input.is_action_pressed("moveDown")))
	inputDirection.x = (int(Input.is_action_pressed("moveRight"))) - (int(Input.is_action_pressed("moveLeft")))
	inputDirection = inputDirection.normalized()

	if Input.is_action_just_pressed("jump"):
		velocity.y = 0
		velocity += Vector3.UP * jumpForce

	if not is_on_floor() and inputDirection.y <= 0:
		acceleration += gravity

	direction += inputDirection.rotated(Vector3.UP, camera.rotation.y)
	acceleration += direction * accelerationSpeed

	velocity += (acceleration) * delta
	velocity.x *= friction
	velocity.z *= friction

	move_and_slide()

	if Input.is_action_just_pressed("punch"):
		fist.scale = Vector3(10,10,10)
	else:
		fist.scale = Vector3(0.0001,0.0001,0.0001)
	
func _on_punch_area_entered(area: Area3D) -> void:
	area.get_parent().velocity -= (camera.transform.basis.z + Vector3.DOWN) * punchForce
	area.get_parent().hurt_a.play()
