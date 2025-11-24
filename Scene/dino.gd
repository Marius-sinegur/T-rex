extends CharacterBody2D

const GRAVITY : int = 4200
const JUMP_SPEED : int = -1800

@onready var anim = $AnimatedSprite2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	velocity.y += GRAVITY * delta
	if is_on_floor():
		if not get_parent().game_running:
			$AnimatedSprite2D.play("idle")
		else:
			$RunCol.disabled = false
			if Input.is_action_pressed("ui_accept"):
				velocity.y = JUMP_SPEED
				$JumpSound.play()
			elif Input.is_action_pressed("ui_down"):
				anim.play("duck")
				$RunCol.disabled = true
			else: 
				anim.play("run")
	else: 
		anim.play("jump")
		
	move_and_slide()
