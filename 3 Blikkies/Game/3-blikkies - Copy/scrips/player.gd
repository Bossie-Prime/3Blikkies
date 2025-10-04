extends CharacterBody3D

@onready var camera_yaw: Node3D = $camera_yaw
@onready var camera_pitch: Node3D = $camera_yaw/camera_pitch
@onready var visuals: Node3D = $visuals
@onready var animation_player: AnimationPlayer = $visuals/mixamo_base/AnimationPlayer

var SPEED = 3.0
const JUMP_VELOCITY = 4.5

var walking_speed = 3.0
var running_speed = 5.0
var running = false

@export var sens_horizontal = 0.5
@export var sens_vertical = 0.5
@export var pitch_limit_deg = 85.0

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var pitch : float = 0.0


func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _input(event):
	if event is InputEventMouseMotion:
		# Rotate yaw node around Y axis
		camera_yaw.rotation_degrees.y -= event.relative.x * sens_horizontal

		# Rotate pitch node around X axis (clamped)
		pitch -= event.relative.y * sens_vertical
		pitch = clamp(pitch, -pitch_limit_deg, pitch_limit_deg)
		camera_pitch.rotation_degrees.x = pitch


func _physics_process(delta):
	# Sprint toggle
	if Input.is_action_pressed("run"):
		SPEED = running_speed
		running = true
	else:
		SPEED = walking_speed
		running = false

	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# -------- Movement relative to camera yaw --------
	var input_dir := Input.get_vector("left", "right", "forward", "backward")

	if input_dir != Vector2.ZERO:
		var cam_basis = camera_yaw.global_transform.basis
		var forward = cam_basis.z.normalized()   # ✅ fixed so W = forward
		var right = cam_basis.x.normalized()

		var move_dir = (right * input_dir.x + forward * input_dir.y).normalized()

		# Apply velocity
		velocity.x = move_dir.x * SPEED
		velocity.z = move_dir.z * SPEED

		# Rotate visuals to face move direction
		visuals.look_at(global_position + move_dir, Vector3.UP)

		# Animation
		if running:
			if animation_player.current_animation != "running":
				animation_player.play("running")
		else:
			if animation_player.current_animation != "walking":
				animation_player.play("walking")
	else:
		# No input → stop movement
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

		# Idle animation
		if animation_player.current_animation != "idle":
			animation_player.play("idle")

	# Final movement
	move_and_slide()
