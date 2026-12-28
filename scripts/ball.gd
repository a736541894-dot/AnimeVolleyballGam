extends RigidBody3D

func _ready() -> void:
	var visual := MeshInstance3D.new()
	var sphere := SphereMesh.new()
	sphere.radius = 0.22
	sphere.height = 0.44
	visual.mesh = sphere
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.96, 0.88, 0.2)
	material.roughness = 0.45
	visual.material_override = material
	add_child(visual)

	var collision := CollisionShape3D.new()
	var shape := SphereShape3D.new()
	shape.radius = 0.22
	collision.shape = shape
	add_child(collision)
