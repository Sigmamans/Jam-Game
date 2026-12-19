extends Node3D

@onready var player = $player
@onready var enemy = preload("res://Scenes/enemy.tscn")

var enemy_amount = (1) - 1

func _ready() -> void:
	
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	for i in enemy_amount:
		var r = enemy.instantiate()
		r.position = Vector3(randi_range(1,30),0,randi_range(1,30))
		get_tree().current_scene.add_child(r)
	
func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	
	if Input.is_action_just_pressed("punch_left"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	get_tree().call_group("enemy", "update_target_location", player.global_transform.origin)
	
	
