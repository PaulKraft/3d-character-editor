extends Node3D

## Angular velocity in degrees per second.
@export_range(0.0, 360.0, 1.0)
var rotation_speed_deg_per_sec: float = 90.0


func _process(delta: float) -> void:
	rotate_y(calculate_rotation_angle_rad(
		rotation_speed_deg_per_sec,
		delta
	))


static func calculate_rotation_angle_rad(
	speed_deg_per_sec: float,
	delta: float
) -> float:
	var rotation_speed_rad_per_sec: float = deg_to_rad(speed_deg_per_sec)
	var rotation_angle_rad: float = rotation_speed_rad_per_sec * delta
	return rotation_angle_rad
