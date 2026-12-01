extends CharacterBody3D

var mouseAccel: float = 05.00
var mouseMove = Vector2()

# Called when the node enters the scene tree for the first time.

func _input(event) -> void:
	if event is InputEventMouse:
		print("Left mouse click:", event.position)

func _ready() -> void:

	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	pass
