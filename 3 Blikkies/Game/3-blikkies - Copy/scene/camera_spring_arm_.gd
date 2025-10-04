extends SpringArm3D

@export var mouse_sensibility: float = 0.005
@export var min_length: float = 1.0
@export var max_length: float = 4.0
@export var smooth_speed: float = 5.0

# We store the current visible length here
var current_length: float = max_length

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	spring_length = max_length

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotation.y -= event.relative.x * mouse_sensibility
		rotation.x = clamp(rotation.x - event.relative.y * mouse_sensibility, deg_to_rad(-80), deg_to_rad(80))

func _physics_process(delta: float) -> void:
	# Smooth toward the actual (auto-adjusted) length
	var real_length = get("spring_length")  # Godot automatically sets this after collision
	current_length = lerp(current_length, real_length, delta * smooth_speed)
	spring_length = current_length
