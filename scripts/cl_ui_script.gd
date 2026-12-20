extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$questUI.hide()




# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass


func _on_info_button_pressed() -> void:
	$Control.show()
