extends GutTest

const RotationController = preload(
    "res://rotation_controller.gd"
)

func test_rotation_angle_at_90_deg_per_sec() -> void:
	# Arrange
	var speed_deg_per_sec: float = 90.0
	var delta: float = 1.0
	
	# Act
	var actual: float = RotationController.calculate_rotation_angle_rad(
		speed_deg_per_sec, 
		delta
		)
	
	# Assert
	var tolerance: float = 0.000001
	var expected: float = PI/2
	assert_almost_eq(actual, expected, tolerance)
