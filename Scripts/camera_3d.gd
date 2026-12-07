extends Camera3D

var rot_x:float = 0
var rot_y:float = 0

func _input(event):
	if event is InputEventMouseMotion:
		rot_x -= event.screen_relative.x * Globals.mouseSensitivity
		rot_y -= event.screen_relative.y * Globals.mouseSensitivity
		rot_y = clamp(rot_y, -1.57, 1.57) #stinky radians
		transform.basis = Basis() # reset rotation
		rotate_object_local(Vector3.UP, rot_x) # first rotate in Y
		rotate_object_local(Vector3.RIGHT, rot_y) # then rotate in X
