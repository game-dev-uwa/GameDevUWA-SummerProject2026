extends CharacterBody3D

const SPEED = 2.0
const JUMP_VELOCITY = 1.5
const SENSITIVITY = 0.005

@onready var cam = $yaw/pitch/Camera3D
@onready var yaw = $yaw
@onready var pitch = $yaw/pitch

@onready var crosshair = $Control/crosshair

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var isPaused = false
var pauseMenu
var sprintSpeed = 1

var dead = false

func _ready():
	#pauseMenu = get_tree().get_first_node_in_group("pauseMenu")
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

#func hit() -> void:
#	$AudioStreamPlayer3D.play()
#	$Timer.start()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		yaw.rotate_y(-event.relative.x * SENSITIVITY)
		pitch.rotate_x(-event.relative.y * SENSITIVITY)
		pitch.rotation.x = clamp(pitch.rotation.x, -PI/2, PI/2)


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("esc"):
		if get_tree().paused == false:
			get_tree().paused = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			get_node("PauseMenu").show()
	
	if not dead:
		if not is_on_floor():
			velocity.y -= gravity * delta
			velocity.y = clamp(velocity.y, -3, 3)

		# Handle jump.
		if Input.is_action_just_pressed("jump"):
			if is_on_floor():
				velocity.y = JUMP_VELOCITY
		else:
			if Input.is_action_pressed("jump") and not is_on_floor():
				velocity.y = JUMP_VELOCITY

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var input_dir := Input.get_vector("back", "forward", "left", "right")
		
		var movement_dir_3d = yaw.basis.x * input_dir.y - yaw.basis.z * input_dir.x * sprintSpeed
		
		
		if Input.is_action_pressed("run"):
			#sprintSpeed = 1.5
			velocity = movement_dir_3d * 5
		#else:
			#sprintSpeed = 1
		
		position += movement_dir_3d * SPEED * delta
		
		#if Input.is_action_just_pressed("shoot") and !gun_anim.is_playing() and not pauseMenu.leftmouseDead and not get_parent().gameover and not win.visible:
		#	bulletInstance = bullet.instantiate()
		#	bulletInstance.position = raycast.global_position
		#	bulletInstance.transform.basis = raycast.global_transform.basis
		#	get_parent().add_child(bulletInstance)
		#	gun_anim.play("shoot")
		#	gun.get_node("AudioStreamPlayer3D").play()
	var horizontal = Vector2(velocity.x, velocity.z).move_toward(Vector2.ZERO, 0.05)
	velocity.x = horizontal.x
	velocity.z = horizontal.y

	move_and_slide()
	
	#get all collisions after moving
	#for i in get_slide_collision_count():
	#	var collision = get_slide_collision(i)
	#	if collision.get_collider() is RigidBody3D:
	#		var body = collision.get_collider()
	#		
			# Apply force in the opposite direction of collision
	#		body.apply_impulse(-collision.get_normal() * 100000000000, collision.get_position() - body.global_position)
