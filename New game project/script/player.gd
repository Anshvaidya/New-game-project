extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D




const SPEED = 300.0
const JUMP_VELOCITY = -1000.0
var is_attacking = false

func _physics_process(delta: float) -> void:
	
	if is_attacking:
		if not is_on_floor():
			velocity += get_gravity() * delta
		move_and_slide()
		return
		
	# jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		animated_sprite_2d.play("jump")
	
	# gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
		animated_sprite_2d.play("jump")
		
	# movement
	var direction = Input.get_axis("left", "right")
	
	if direction != 0:
		velocity.x = direction * SPEED
		animated_sprite_2d.play("run")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		animated_sprite_2d.play("idle")
		
	
		
	# attack
	if Input.is_action_just_pressed("attack") and not is_attacking:
		is_attacking = true
		animated_sprite_2d.play("attack")
		
		
		
	move_and_slide()
	
	
	
	  
	
	if direction == 1.0:
		animated_sprite_2d.flip_h = false
	if direction == -1.0:
		animated_sprite_2d.flip_h = true


func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "attack":
		is_attacking = false
		animated_sprite_2d.play("idle")
