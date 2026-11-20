extends CharacterBody2D

var target: Vector2

@export var speed = 400
func _ready() -> void:
	target = global_position

func _input(event):
	if event.is_action_pressed("click"):
		target = get_global_mouse_position()

func _physics_process(delta):
	velocity = global_position.direction_to(target) * speed
	if global_position.distance_to(target) > 10:
		move_and_slide()
