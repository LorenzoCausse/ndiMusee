extends CanvasLayer

@onready var titre: Label = $Panel/VBoxContainer/Titre
@onready var texte: Label = $Panel/VBoxContainer/Texte

func _ready() -> void:
	hide()

func afficher(t: String, contenu: String) -> void:
	titre.text = t
	texte.text = contenu
	$Panel.modulate.a = 0.0
	show()
	create_tween().tween_property($Panel, "modulate:a", 1.0, 0.2)

func cacher() -> void:
	
	
	create_tween().tween_property($Panel, "modulate:a", 0.0, 0.2)
	await get_tree().create_timer(0.2).timeout
	hide()
