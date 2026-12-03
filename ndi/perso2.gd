extends CharacterBody2D

const SPEED = 300.0

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("gauche", "droit", "haut", "bas")
	velocity = direction * SPEED
	move_and_slide()
