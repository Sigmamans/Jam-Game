extends CharacterBody3D

@onready var target = $"../player"
@onready var hurt_a = $AnimatedSprite3D
@onready var nav = $NavigationAgent3D

var stunMeter = 0

var accelerationSpeed:float = 30
var acceleration:Vector3
var life_switch = true

@export var friction:float = 0.95
@export var gravity:Vector3 = Vector3(0, -10, 0)

var health:float
var maxHealth:float = 200.0

func _ready() -> void:
	hurt_a.pause()
	health = maxHealth

func _physics_process(delta: float) -> void:
	acceleration = Vector3.ZERO
	if not is_on_floor():
		acceleration += gravity
	
	if stunMeter > 0:
		stunMeter -= 1
	
	if stunMeter > 100:
		print("stunned")
		stunMeter = 0
	
	var next_location = nav.get_next_path_position()
	var current_location = global_transform.origin
	acceleration += (next_location - current_location).normalized() * accelerationSpeed
	
	velocity += acceleration * delta
	
	velocity.x *= friction
	velocity.z *= friction
	#velocity += velocity.move_toward(new_velocity, 1)
	
	move_and_slide()
	
	if health <= 0 and life_switch:
		print(1)
		$GPUParticles3D.emitting = true
		$CollisionShape3D.queue_free()
		$AnimatedSprite3D.queue_free()
		$Hit_box.queue_free()
		life_switch = false

func update_target_location(target_location):
	nav.set_target_position(target_location)

func hurt():
	hurt_a.play()
	

func _on_animated_sprite_3d_animation_looped() -> void:
	hurt_a.pause()





func _on_gpu_particles_3d_finished() -> void:
	queue_free()
