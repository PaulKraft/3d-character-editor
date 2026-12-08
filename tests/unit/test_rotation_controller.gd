extends GutTest

const RotationController = preload(
    "res://rotation_controller.gd"
)

const ANGLE_TOLERANCE_RAD: float = 0.000001


func _assert_rotation_angle(
	speed_deg_per_sec: float,
	delta: float,
	expected: float
) -> void:
	# Act
	var actual: float = RotationController.calculate_rotation_angle_rad(
		speed_deg_per_sec,
		delta
	)

	# Assert
	assert_almost_eq(actual, expected, ANGLE_TOLERANCE_RAD)


func test_rotation_angle_at_90_deg_per_sec() -> void:
	_assert_rotation_angle(
		90.0,
		1.0,
		PI / 2.0
		)


func test_rotation_angle_at_zero_speed() -> void:
	_assert_rotation_angle(
		0.0,
		1.0,
		0.0
		)


func test_rotation_angle_at_max_speed() -> void:
	_assert_rotation_angle(
		360.0,
		1.0,
		PI * 2.0
		)


func test_rotation_angle_at_45_deg_per_sec()-> void:
	_assert_rotation_angle(
		45.0,
		1.0,
		PI / 4.0
		)


func test_rotation_angle_at_180_deg_per_sec()-> void:
	_assert_rotation_angle(
		180.0,
		1.0,
		PI
		)


func test_rotation_angle_at_zero_delta()-> void:
	_assert_rotation_angle(
		90.0,
		0.0,
		0.0
		)


func test_rotation_angle_at_half_second_delta()-> void:
	_assert_rotation_angle(
		90.0,
		0.5,
		PI / 4.0
		)


func test_rotation_angle_at_60_fps_delta()-> void:
	_assert_rotation_angle(
		90.0,
		1.0 / 60.0,
		PI / 120.0
		)


func test_rotation_angle_at_extreme_float_speed() -> void:
	#Arrange
	var speed_deg_per_sec: float = 1.79769e308
	var delta: float = 1.0

	#Act
	var actual: float = RotationController.calculate_rotation_angle_rad(
		speed_deg_per_sec,
		delta
	)

	#Assert
	var tolerance: float = ANGLE_TOLERANCE_RAD
	var expected: float = PI / (180 / 1.79769e308)
	assert_almost_eq(actual, expected, tolerance)
