extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var inreaseau = false
var inai = false
var inrobot = false
var infin = false

func _ready() -> void:
	popup.cacher()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and inreaseau == true:
		#get_tree().change_scene_to_file("res://scene/title.tscn")
		print("passer")
		pass
		
	if Input.is_action_just_pressed("ui_accept") and inai == true:
		#get_tree().change_scene_to_file("res://scene/title.tscn")
		print("passer")
		pass
		
	if Input.is_action_just_pressed("ui_accept") and inrobot == true:
		#get_tree().change_scene_to_file("res://scene/title.tscn")
		print("passer")
		pass
		
	if Input.is_action_just_pressed("ui_accept") and infin == true:
		#get_tree().change_scene_to_file("res://scene/title.tscn")
		print("passer")
		pass


	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


@onready var popup = $"../Popup"

func _on_reseau_body_entered(body: Node2D) -> void:
	inreaseau = true
	popup.afficher("Réseau", "Texte sur le réseau...")

func _on_reseau_body_exited(body: Node2D) -> void:
	inreaseau = false
	popup.cacher()

func _on_ia_body_entered(body: Node2D) -> void:
	inai = true
	popup.afficher("Intelligence artificielle", "Texte sur l'IA...")

func _on_ia_body_exited(body: Node2D) -> void:
	inai = false
	popup.cacher()


func _on_robot_body_entered(body: Node2D) -> void:
	inrobot = true
	popup.afficher("Robot ia", "Texte sur le robot...")


func _on_robot_body_exited(body: Node2D) -> void:
	inrobot = false
	popup.cacher()


func _on_fin_body_entered(body: Node2D) -> void:
	infin = true
	popup.afficher("Fin de l'humanité)", "Texte sur la fin...")


func _on_fin_body_exited(body: Node2D) -> void:
	infin = false
	popup.cacher()
