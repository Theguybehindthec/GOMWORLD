extends CharacterBody3D

@onready var pivot = $Pivot
@export var sens = 1
@export var SPEED = 5.0
const JUMP_VELOCITY = 7.0
@export var SPRINT_MULTI = 2.0
@export var PUNCH_COUNT = 0.0
const DASH = 50.0
var delay = 1.0



func _input(event):
	if event is InputEventMouseMotion:
		rotate_y(deg_to_rad(-event.relative.x * sens))
		pivot.rotate_x(deg_to_rad(-event.relative.y * sens))
		pivot.rotation.x = clamp(pivot.rotation.x, deg_to_rad(-60), deg_to_rad(45))
func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		
	if Input.is_action_pressed("sprint") and not Input.is_action_just_pressed("dash"):
		velocity.x *= SPRINT_MULTI
		velocity.z *= SPRINT_MULTI
	if Input.is_action_just_pressed("dash"):
		velocity.x = pivot.rotation.x * 20
	
	move_and_slide()
