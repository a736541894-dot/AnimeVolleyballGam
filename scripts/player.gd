extends CharacterBody3D

const MOVE_SPEED := 5.0
const JUMP_SPEED := 5.5
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready() -> void:
	var body_mesh := MeshInstance3D.new()
	var capsule := CapsuleMesh.new()
	capsule.radius = 0.38
	capsule.height = 1.8
	body_mesh.mesh = capsule
	body_mesh.position.y = 0.9
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.88, 0.91, 0.98)
	body_mesh.material_override = material
	add_child(body_mesh)

	var collision := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.radius = 0.38
	shape.height = 1.8
	collision.shape = shape
	collision.position.y = 0.9
	add_child(collision)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

	var input_dir := Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")
	)
	var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()
	velocity.x = direction.x * MOVE_SPEED
	velocity.z = direction.z * MOVE_SPEED

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_SPEED

	if Input.is_action_just_pressed("hit"):
		_hit_ball()

	move_and_slide()

func _hit_ball() -> void:
	var ball := get_tree().current_scene.get_node_or_null("Volleyball") as RigidBody3D
	if ball == null:
		return
	if global_position.distance_to(ball.global_position) <= 3.2:
		var push_dir := (ball.global_position - global_position).normalized()
		ball.apply_central_impulse(push_dir * 4.0 + Vector3(0, 5.0, 0))
