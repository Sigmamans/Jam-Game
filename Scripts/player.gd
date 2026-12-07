extends CharacterBody3D

@onready var fist = $Camera3D/Punch/CollisionShape3D

var direction:Vector3
var facing:Vector3
@onready var camera:Camera3D = $Camera3D
var inputDirection:Vector3

@export var acceleration:Vector3
@export var accelerationSpeed:float = 10

@export var friction:float = 0.9


func _physics_process(delta: float) -> void:
	acceleration = Vector3.ZERO
	inputDirection.x = (int(Input.is_action_pressed("Backward")) - int(Input.is_action_pressed("Forward")))
	#inputDirection.z
	inputDirection.y = (int(Input.is_action_pressed("Right")) - int(Input.is_action_pressed("Left")))
	inputDirection = inputDirection.normalized()

	#direction += (Vector3.UP) * (int(Input.is_action_pressed("Jump")) - int(Input.is_action_pressed("Down")))

	direction = inputDirection

	if Input.is_action_just_pressed("Jump"):
		pass

	acceleration += Vector3(direction.y, 0, direction.x) * accelerationSpeed * delta

	velocity += (acceleration)
	velocity *= (friction)

	move_and_slide()
	
	if Input.is_action_just_pressed("Punch"):
		fist.scale = Vector3(10,10,10)
	else:
		fist.scale = Vector3(0.0001,0.0001,0.0001)
	
func _on_punch_area_entered(area: Area3D) -> void:
	area.get_parent().velocity = velocity + Vector3(1000,1000,1000)
