extends CharacterBody2D

class_name Bird

signal game_started

@export var gravity: float = 900.0
@export var jump_force = -300
@export var rotation_speed = 2     

@onready var animation_player: AnimationPlayer = $AnimationPlayer

const MAX_SPEED = 400

var is_running = false
var should_process_input = true

func _ready():
	velocity = Vector2.ZERO
	animation_player.play("idle")
	
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump") and should_process_input:
		
		if !is_running:
			game_started.emit()
			is_running = true
			animation_player.play("flap_wings")
		
		jump()
	
	if !is_running:
		return
	velocity.y += gravity * delta
	velocity.y = min(velocity.y, MAX_SPEED)
	
	move_and_collide(velocity * delta)
	
	rotate_bird()
		
func jump():
	velocity.y = jump_force
	rotation = deg_to_rad(-30)
	animation_player.play("flap_wings")
	
func rotate_bird():
	var target_rotation = 0.0
	
	if velocity.y > 0:
		target_rotation = deg_to_rad(90)
	else:
		target_rotation = deg_to_rad(-30)
	
	rotation = lerp(rotation, target_rotation, 0.1)

func stop():
	is_running = false
	animation_player.stop()
	gravity = 0
	velocity = Vector2.ZERO

func kill():
	should_process_input = false
