extends Node3D

## Angular velocity: 90 degrees per second.
const ROTATION_SPEED_RAD_PER_SEC: float = PI / 2.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var rotation_angle: float = ROTATION_SPEED_RAD_PER_SEC * delta
	rotate_y(rotation_angle)
