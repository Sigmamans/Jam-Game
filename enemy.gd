extends CharacterBody3D

@onready var target = $"../player"

@onready var nav = $NavigationAgent3D

var speed = 5.5
var gravity = 90.8

var direction = Vector3()

	

func _physics_process(delta: float) -> void:
	
	if not is_on_floor(): #gravity handle
		velocity.y -= gravity
	else:
		velocity.y -= 20
	
	var next_location = nav.get_next_path_position()
	var current_location = global_transform.origin
	var new_velocity = (next_location - current_location).normalized() * speed
	
	velocity = velocity.move_toward(new_velocity,1.25)
	
	nav.set_
	
	move_and_slide()
	
	print(nav.get_next_path_position())


func _on_navigation_agent_3d_path_changed() -> void:
	pass # Replace with function body.
