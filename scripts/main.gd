extends Node3D

const PLAYER_SCRIPT = preload("res://scripts/player.gd")
const BALL_SCRIPT = preload("res://scripts/ball.gd")

func _ready() -> void:
	_build_environment()
	_build_court()
	_build_net()
	_build_player()
	_build_ball()
	_build_camera()
	_build_hud()

func _mat(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	return material

func _add_box(parent: Node3D, size: Vector3, pos: Vector3, color: Color, with_collision := false) -> Node3D:
	var body: Node3D
	if with_collision:
		body = StaticBody3D.new()
	else:
		body = Node3D.new()
	body.position = pos
	parent.add_child(body)

	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	mesh_instance.material_override = _mat(color)
	body.add_child(mesh_instance)

	if with_collision:
		var collision := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		collision.shape = shape
		body.add_child(collision)
	return body

func _build_environment() -> void:
	var world := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.08, 0.11, 0.17)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.72, 0.78, 0.9)
	env.ambient_light_energy = 0.65
	world.environment = env
	add_child(world)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -28, 0)
	sun.light_energy = 1.0
	add_child(sun)

func _build_court() -> void:
	_add_box(self, Vector3(18.0, 0.3, 9.0), Vector3(0, -0.25, 0), Color(0.10, 0.32, 0.55), true)
	_add_box(self, Vector3(18.2, 0.12, 9.2), Vector3(0, -0.46, 0), Color(0.055, 0.065, 0.085), true)
	_add_box(self, Vector3(0.06, 0.018, 9.0), Vector3(0, -0.087, 0), Color.WHITE)
	_add_box(self, Vector3(0.05, 0.02, 9.0), Vector3(-3, -0.075, 0), Color.WHITE)
	_add_box(self, Vector3(0.05, 0.02, 9.0), Vector3(3, -0.075, 0), Color.WHITE)
	_add_box(self, Vector3(18, 0.02, 0.06), Vector3(0, -0.075, -4.5), Color.WHITE)
	_add_box(self, Vector3(18, 0.02, 0.06), Vector3(0, -0.075, 4.5), Color.WHITE)
	_add_box(self, Vector3(0.06, 0.02, 9), Vector3(-9, -0.075, 0), Color.WHITE)
	_add_box(self, Vector3(0.06, 0.02, 9), Vector3(9, -0.075, 0), Color.WHITE)

func _build_net() -> void:
	_add_box(self, Vector3(0.12, 2.15, 9.0), Vector3(0, 1.15, 0), Color(0.07, 0.075, 0.09), true)
	_add_box(self, Vector3(0.16, 2.5, 0.16), Vector3(0, 1.2, -4.65), Color(0.82, 0.84, 0.9), true)
	_add_box(self, Vector3(0.16, 2.5, 0.16), Vector3(0, 1.2, 4.65), Color(0.82, 0.84, 0.9), true)
	_add_box(self, Vector3(0.14, 0.08, 9.3), Vector3(0, 2.25, 0), Color.WHITE)

func _build_player() -> void:
	var player := CharacterBody3D.new()
	player.name = "Player"
	player.position = Vector3(-5, 0, 0)
	player.set_script(PLAYER_SCRIPT)
	add_child(player)

func _build_ball() -> void:
	var ball := RigidBody3D.new()
	ball.name = "Volleyball"
	ball.position = Vector3(-2, 2.0, 0)
	ball.mass = 0.27
	ball.linear_damp = 0.08
	ball.angular_damp = 0.12
	ball.set_script(BALL_SCRIPT)
	add_child(ball)

func _build_camera() -> void:
	var camera := Camera3D.new()
	camera.position = Vector3(-10, 7, 10)
	camera.look_at(Vector3(0, 0.8, 0), Vector3.UP)
	camera.current = true
	add_child(camera)

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var label := Label.new()
	label.text = "ANIME VOLLEYBALL  |  PROTOTYPE 0.1\nMove: WASD / Arrows    Jump: Space    Hit: Enter"
	label.position = Vector2(18, 14)
	label.add_theme_font_size_override("font_size", 18)
	label.add_theme_color_override("font_color", Color.WHITE)
	layer.add_child(label)
