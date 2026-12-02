extends CharacterBody3D

# Camera
@onready var camera = $PlayerCamera
@export var mouseAccel: float = 0.001
# Camera End

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouseAccel)
		camera.rotate_x(-event.relative.y * mouseAccel)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-89), deg_to_rad(89))
