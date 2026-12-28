extends Node2D

@export var quest_name: String
@export var quest_time: String
@export_multiline var quest_description: String
@export_multiline var quest_reward: String
@export var quest_type: String
@export var quest_texture: Texture2D
@onready var sprite = $questMakerImage
@export var quest_additional: Array[String] = []
@export var quest_enemies: Array[String] = []
@export var year_early: bool
@export var year_mid: bool
@export var year_late: bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#var texture_type = preload("res://assets/quest_combat_2.png")
	#if quest_type == "investigation":
		#texture_type = preload("res://assets/quest_investigate_2.png")
	#if quest_type == "politics":
		#texture_type = preload("res://assets/quest_rp_2.png")
	#$questMakerImage.texture = texture_type
	if quest_texture != null and sprite != null:
		sprite.texture = quest_texture
	else:
		print("Missing sprite or quest texture!")
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
	
