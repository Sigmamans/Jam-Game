extends CharacterBody3D

@onready var target = $"../player"

@onready var nav = $NavigationAgent3D

var speed = 90.5
var gravity = 9.8

var direction = Vector3()

	

func _process(delta):
	nav.target_position = target.position
	
	if not is_on_floor(): #gravity handle
		velocity.y -= gravity * delta
	else:
		velocity.y -= 2
	
	var next_location = nav.get_next_path_position() * delta
	var current_location = global_transform.origin
	var new_velocity = (next_location - current_location).normalized() * speed
	
	velocity = velocity.move_toward(new_velocity,0.25)
	
	move_and_slide()
	
	print(nav.get_next_path_position())

	
	
	
	
	


	
	

	
