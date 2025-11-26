extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_MainMenu_pressed() -> void:
	# dezactivăm pauza înainte de schimbarea scenei
	get_tree().paused = false

	# schimbăm scena către meniul principal
	get_tree().change_scene_to_file("res://Scene/main_menu.tscn")
