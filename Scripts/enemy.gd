extends CharacterBody3D
@onready var bloodDecal = preload("res://Scenes/blood_splat.tscn")
@onready var target = $"../player"
@onready var hurt_a:AnimatedSprite3D = $AnimatedSprite3D
@onready var nav = $NavigationAgent3D
@onready var blood_point:ShapeCast3D = $ShapeCast3D
var stunMeter = 0

@onready var hit = $Hit_box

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
	print(acceleration)
	acceleration = Vector3.ZERO
	if not is_on_floor():
		acceleration += gravity
	
	if stunMeter > 0:
		stunMeter -= 1
	
	if stunMeter > 100:
		stunMeter = 0
	
	var next_location = nav.get_next_path_position()
	var current_location = global_transform.origin
	acceleration += (next_location - current_location).normalized() * accelerationSpeed
	
	velocity += acceleration * delta
	
	velocity.x *= friction
	velocity.z *= friction
	
	move_and_slide()
	
	if health <= 0 and life_switch:
		var decal = bloodDecal.instantiate()
		decal.position = blood_point.get_collision_point(1)
		decal.rotation = blood_point.get_collision_normal(1)
		get_tree().current_scene.add_child(decal)
		
		velocity = Vector3(0,0,0)
		
		$GPUParticles3D.emitting = true
		
		$CollisionShape3D.queue_free()
		$AnimatedSprite3D.queue_free()
		$Hit_box.queue_free()
		
		life_switch = false


func update_target_location(target_location):
	nav.set_target_position(target_location)

func hurt():
	hurt_a.stop()
	hurt_a.play()
	
func _on_animated_sprite_3d_animation_looped() -> void:
	hurt_a.pause()

func _on_gpu_particles_3d_finished() -> void:
	queue_free()
