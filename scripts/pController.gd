extends CharacterBody3D

@onready var camera = $PlayerCamera
@export var mouseAccel: float = 0.001

func _ready(): 

	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event):
	if event is InputEventMouseMotion:

		## Rotates Y axis of camera. 
		rotate_y(-event.relative.x * mouseAccel)
		camera.rotate_x(-event.relative.y * mouseAccel)
		#camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-89), deg_to_rad(89))
