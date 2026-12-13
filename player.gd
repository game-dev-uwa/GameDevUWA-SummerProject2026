extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5

@export var max_oxygen: float = 100.0
@export var oxygen_drain_rate: float = 5.0  # Units drained per second

@onready var oxygen_bar: TextureProgressBar = $ResourceUI/OxygenBar
@onready var death_message: RichTextLabel = $ResourceUI/OutOfOxygen

var current_oxygen: float
var oxygen_draining: bool


func _ready() -> void:
	death_message.visible = false
	current_oxygen = max_oxygen
	oxygen_bar.max_value = max_oxygen
	oxygen_bar.value = current_oxygen
	oxygen_draining = true


func _process(delta: float) -> void:
	if oxygen_draining and current_oxygen > 0.0:
		current_oxygen = maxf(current_oxygen - oxygen_drain_rate*delta, 0.0)
		oxygen_bar.value = current_oxygen
	if current_oxygen == 0.0:
		# RUN OUT OF OXYGEN -> SOMETHING BAD HAPPENS
		oxygen_draining = false
		death_message.visible = true
		pass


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

	move_and_slide()
