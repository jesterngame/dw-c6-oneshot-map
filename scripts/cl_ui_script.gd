extends CanvasLayer

@onready var buttonEarly: TextureButton = $HBoxContainer/yearEarly
@onready var buttonMid: TextureButton = $HBoxContainer/yearMid
@onready var buttonLate: TextureButton = $HBoxContainer/yearLate

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$questUI.hide()




# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass


func _on_info_button_pressed() -> void:
	$Control.show()


func _on_year_early_pressed() -> void:
	var texFalse = load("res://assets/btn-year-early-f.png")
	var texTure = load("res://assets/btn-year-early-t.png")

	if buttonEarly.texture_normal == texTure:
		buttonEarly.texture_normal = texFalse
	else:
		buttonEarly.texture_normal = texTure
	for child in $"../questMarkerController2".get_children():
		if buttonEarly.texture_normal == texTure:
			if child.year_early:
				child.show()
		else:
			if child.year_early && ((child.year_mid && buttonMid.texture_normal == load("res://assets/btn-year-mid-f.png")) || !child.year_mid) && ((child.year_late && buttonLate.texture_normal == load("res://assets/btn-year-late-f.png")) || !child.year_late):
				child.hide()


func _on_year_mid_pressed() -> void:
	var texFalse = load("res://assets/btn-year-mid-f.png")
	var texTure = load("res://assets/btn-year-mid-t.png")

	if buttonMid.texture_normal == texTure:
		buttonMid.texture_normal = texFalse
	else:
		buttonMid.texture_normal = texTure
	for child in $"../questMarkerController2".get_children():
		if buttonMid.texture_normal == texTure:
			if child.year_mid:
				child.show()
		else:
			if child.year_mid && ((child.year_early && buttonEarly.texture_normal == load("res://assets/btn-year-early-f.png")) || !child.year_early) && ((child.year_late && buttonLate.texture_normal == load("res://assets/btn-year-late-f.png")) || !child.year_late):
				child.hide()


func _on_year_late_pressed() -> void:
	var texFalse = load("res://assets/btn-year-late-f.png")
	var texTure = load("res://assets/btn-year-late-t.png")

	if buttonLate.texture_normal == texTure:
		buttonLate.texture_normal = texFalse
	else:
		buttonLate.texture_normal = texTure
	for child in $"../questMarkerController2".get_children():
		if buttonLate.texture_normal == texTure:
			if child.year_late:
				child.show()
		else:
			if child.year_late && ((child.year_early && buttonEarly.texture_normal == load("res://assets/btn-year-early-f.png")) || !child.year_early) && ((child.year_mid && buttonMid.texture_normal == load("res://assets/btn-year-mid-f.png")) || !child.year_mid):
				child.hide()
