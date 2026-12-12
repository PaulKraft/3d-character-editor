extends GutTest

const RotationController = preload(
	"res://rotation_controller.gd"
)

const ANGLE_TOLERANCE_RAD: float = 0.000001

var target_node: Node3D
var controller: RotationController


func before_each() -> void:
	target_node = autofree(Node3D.new())
	controller = autofree(RotationController.new())

	controller.target = target_node


func test_target_rotates_at_90_deg_per_sec() -> void:
	_assert_rotation_angle(
		90.0,
		1.0,
		PI / 2.0
	)


func test_target_does_not_rotate_at_zero_speed() -> void:
	_assert_rotation_angle(
		0.0,
		1.0,
		0.0
	)


func test_processing_is_disabled_when_target_is_missing() -> void:
	# Arrange
	controller.target = null

	# Act
	add_child(controller)

	# Assert
	assert_true(
		controller.is_inside_tree(),
		"Controller must be inside the scene tree."
	)

	assert_false(
		controller.is_processing(),
		"Processing must be disabled when target is missing."
	)


func test_processing_is_enabled_when_target_is_assigned() -> void:
	# Arrange
	# Valid target is assigned in before_each().

	# Act
	add_child(target_node)
	add_child(controller)

	# Assert
	assert_true(
		controller.is_inside_tree(),
		"Controller must be inside the scene tree."
	)

	assert_true(
		controller.is_processing(),
		"Processing must be enabled when target is assigned."
	)


func _assert_rotation_angle(
	rotation_speed_deg_per_sec: float,
	delta: float,
	expected_angle_rad: float
) -> void:
	# Arrange
	controller.rotation_speed_deg_per_sec = rotation_speed_deg_per_sec

	# Act
	controller._process(delta)
	var actual_angle_rad: float = target_node.rotation.y

	# Assert
	assert_almost_eq(
		actual_angle_rad,
		expected_angle_rad,
		ANGLE_TOLERANCE_RAD
	)
