extends CharacterBody2D

@export var gravity: float = 1200.0
@export var flap_force: float = -360.0
var is_dead: bool = false

signal died

func _physics_process(delta: float) -> void:
	if is_dead:
		return

	velocity.y += gravity * delta

	if Input.is_action_just_pressed("flap"):
		velocity.y = flap_force

	move_and_slide()

	if get_slide_collision_count() > 0:
		die()

	rotation = lerp_angle(rotation, deg_to_rad(clamp(velocity.y * 0.05, -30, 60)), 0.2)

	if global_position.y < -40 or global_position.y > 700:
		die()

func die() -> void:
	if is_dead:
		return
	is_dead = true
	emit_signal("died")
