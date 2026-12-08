extends CharacterBody3D

@onready var target = $"../player"

@onready var nav = $NavigationAgent3D

var speed = 5.5
var gravity:Vector3 = Vector3(0, -10, 0)
var direction:Vector3
var acceleration:Vector3
@onready var hurt_a = $AnimatedSprite3D
func _ready() -> void:
	hurt_a.pause()
func _physics_process(delta: float) -> void:
	
	if not is_on_floor(): #gravity handle
		acceleration += gravity
	
	var next_location = nav.get_next_path_position()
	var current_location = global_transform.origin
	var new_velocity = (next_location - current_location).normalized() * speed
	
	velocity = velocity.move_toward(new_velocity, 1)
	
	move_and_slide()
	
func update_target_location(target_location):
	nav.set_target_position(target_location)


func _on_animated_sprite_3d_animation_looped() -> void:
	hurt_a.pause()
