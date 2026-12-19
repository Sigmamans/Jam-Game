extends CharacterBody3D

@onready var punch = $Camera3D/Punch
@onready var b = $CollisionShape3D

var punchForce:float = 20
var punchDamage:float = 10
var direction:Vector3
var facing:Vector3
@onready var camera:Camera3D = $Camera3D
var inputDirection:Vector3

var blood:float = 0
var bloodDrop:float = 0.003

var wall_normal = Vector3()


@export var acceleration:Vector3
var accelerationSpeed:float = 0
@export var walkAccelerationSpeed:float = 40
@export var sprintAccelerationSpeed:float = 200
@export var crouchAccelerationSpeed:float = 20

var defaultShapeHeight:float = 2.0
var crouchedShapeHeight:float = 1.0
var crouchSpeed:float = 0.1
var crouchAddSpeed:float = 1.1

@export var jumpForce:float = 5
var jumpBuffer:float = 10
var jumpTimer:float = 0

@export var friction:float = 0.9
@export var gravity:Vector3 = Vector3(0, -10, 0)

func _physics_process(delta: float) -> void:
	
	#https://www.youtube.com/watch?v=IrDfH1XgdoM
	blood -= bloodDrop
	blood = clamp(blood,0,100)
	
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
		if jumpTimer > 0:
			velocity.y = 0
			velocity += Vector3.UP * jumpForce
	
	if Input.is_action_pressed("sprint"):
		accelerationSpeed = sprintAccelerationSpeed
	
	if Input.is_action_pressed("crouch"):
		accelerationSpeed = crouchAccelerationSpeed
		b.shape.height = lerpf(b.shape.height, crouchedShapeHeight, crouchSpeed)
	else:
		b.shape.height = lerpf(b.shape.height, defaultShapeHeight, crouchSpeed)
	
	if not is_on_floor() and inputDirection.y <= 0:
		acceleration += gravity
	
	direction += inputDirection.rotated(Vector3.UP, camera.rotation.y)
	acceleration += direction * accelerationSpeed
	
	velocity += (acceleration) * delta
	velocity.x *= friction
	velocity.z *= friction
	
	move_and_slide()
	jumpTimer -= 1
	
	if Input.is_action_just_pressed("punch_left") or Input.is_action_just_pressed("punch_right"): #Punch input
		for area in punch.get_overlapping_areas():
			area.get_parent().velocity -= (camera.transform.basis.z) * punchForce * blood
			area.get_parent().velocity += (Vector3.UP/4 * punchForce/2) * blood
			area.get_parent().hurt()
			area.get_parent().health -= punchDamage * blood
			area.get_parent().stunMeter += 50
			
			blood += 1
