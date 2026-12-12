extends CharacterBody3D

@onready var fist = $Camera3D/Punch/CollisionShape3D
@onready var fist_part2 = $Camera3D/Punch/CollisionShape3D2
@onready var b = $CollisionShape3D
@export var punchForce:float = 10
var punchDamage:float = 10
var direction:Vector3
var facing:Vector3
@onready var camera:Camera3D = $Camera3D
var inputDirection:Vector3

var blood:float = 0



@export var acceleration:Vector3
var accelerationSpeed:float = 0
@export var walkAccelerationSpeed:float = 40
@export var sprintAccelerationSpeed:float = 60
@export var crouchAccelerationSpeed:float = 20

var defaultShapeHeight:float = 2.0
var crouchedShapeHeight:float = 1.0
var crouchSpeed:float = 0.1
var crouchAddSpeed:float = 1.1
var slideSpeed = 5


@export var jumpForce:float = 5
var jumpBuffer:float = 10
var jumpTimer:float = 0

var friction:float
@export var slideFriction:float = 0.95
@export var normalFriction:float = 0.9
@export var airFriction:float = 0.93
@export var gravity:Vector3 = Vector3(0, -10, 0)

func _physics_process(delta: float) -> void:
	acceleration = Vector3.ZERO
	direction = Vector3.ZERO
	accelerationSpeed = walkAccelerationSpeed
	inputDirection.z = (int(Input.is_action_pressed("moveBackward")) - int(Input.is_action_pressed("moveForward")))
	inputDirection.y = (int(Input.is_action_pressed("moveUp")) - int(Input.is_action_pressed("moveDown")))
	inputDirection.x = (int(Input.is_action_pressed("moveRight"))) - (int(Input.is_action_pressed("moveLeft")))
	inputDirection = inputDirection.normalized()

	if Input.is_action_just_pressed("jump"):
		jumpTimer = jumpBuffer
	
	if is_on_floor():
		friction = normalFriction
		if jumpTimer > 0:
			velocity.y = 0
			velocity += Vector3.UP * jumpForce
	else:
		friction = airFriction
		
	if Input.is_action_pressed("sprint"):
		accelerationSpeed = sprintAccelerationSpeed
		
	if Input.is_action_pressed("crouch"):
		friction = slideFriction
		accelerationSpeed = crouchAccelerationSpeed
		b.shape.height = lerpf(b.shape.height, crouchedShapeHeight, crouchSpeed)
		#position.y -= 1
	else:
		b.shape.height = lerpf(b.shape.height, defaultShapeHeight, crouchSpeed)
		

	if not is_on_floor() and inputDirection.y <= 0:
		acceleration += gravity

	direction += inputDirection.rotated(Vector3.UP, camera.rotation.y)
	acceleration += direction * accelerationSpeed

	velocity += (acceleration) * delta
	velocity.x *= friction
	velocity.z *= friction
	
<<<<<<< HEAD
	
=======
	if Input.is_action_just_pressed("crouch") and is_on_floor():
		velocity += direction * slideSpeed

>>>>>>> d472bf5bc3c38d09b650d37738b37db964d9ed62
	move_and_slide()
	jumpTimer -= 1

	#if Input.is_action_just_pressed("punch"):
		#fist.scale = Vector3(1,1,1)
		#fist_part2.scale = Vector3(1,1,1)
	#else:
		#fist.scale = Vector3(0.00001,0.00001,0.00001)
		#fist_part2.scale = Vector3(0.00001,0.00001,0.00001)
		
	
		
	#print($Camera3D/Punch.get_overlapping_areas())
func _on_punch_area_entered(area: Area3D) -> void:
	area.get_parent().velocity -= (camera.transform.basis.z) * punchForce
	area.get_parent().hurt()
	area.get_parent().health -= punchDamage
	area.get_parent().stunMeter += 50
	
	
