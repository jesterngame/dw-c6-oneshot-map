extends Control

@export var labelText: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$TagLabel.text = "[b]" + labelText.to_upper() + "[/b]"

func set_taglabel(label) -> void:
	labelText = label.to_upper()
	
func set_taggray() -> void:
	$TextureRect.texture = preload("res://assets/tag-blank-unit.png")
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
