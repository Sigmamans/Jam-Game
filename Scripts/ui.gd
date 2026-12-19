extends Node2D

@onready var hands = $Hands
@onready var left_punch = $Hands/PunchLeft322x430
@onready var right_punch = $Hands/PunchRight322x430
@onready var left_hand = $Hands/Fistleft
@onready var right_hand = $Hands/Fistright

@onready var hand_guide = $Hand_guide

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	#hands.position = hands.position.move_toward(hand_guide.position, 500+10 * delta)
	
	if Input.is_action_pressed("moveLeft"):
		hand_guide.position = Vector2(-100.0, 0)
	else:
		hand_guide.position = Vector2(0, 0)
	
	if Input.is_action_pressed("punch_left"):
		left_hand.visible = false
		left_punch.visible = true
	else:
		left_hand.visible = true
		left_punch.visible = false
		
	if Input.is_action_pressed("punch_right"):
		right_hand.visible = false
		right_punch.visible = true
	else:
		right_hand.visible = true
		right_punch.visible = false
