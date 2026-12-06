extends CharacterBody3D

var direction:Vector3
var facing:Vector3
var camera:Camera3D

func _ready() -> void:
	camera = get_node("Camera3D")

func _physics_process(_delta: float) -> void:
	direction = Vector3.ZERO
	direction += (camera.transform.basis.z) * (int(Input.is_action_pressed("Backward")) - int(Input.is_action_pressed("Forward")))
	direction += (camera.transform.basis.x) * (int(Input.is_action_pressed("Right")) - int(Input.is_action_pressed("Left")))
	
	#direction += (Vector3.UP) * (int(Input.is_action_pressed("Jump")) - int(Input.is_action_pressed("Down")))
	
	if Input.is_action_just_pressed("Jump"):
		pass
	
	velocity = direction * 20
	
	move_and_slide()


func _on_punch_area_entered(area: Area3D) -> void:
	area.get_parent().velocity = velocity + Vector3(1000,1000,1000)
