extends Control

var tag_scene = load("res://tag.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
	
func set_quest_name(name_text) -> void:
	$VBoxContainer/HBoxContainer/QuestName.text = name_text
	
func set_new_tags(tagsarray) -> void:
	if tagsarray.size() > 0:
		$VBoxContainer/HBoxATagsScenes.show()
	else:
		$VBoxContainer/HBoxATagsScenes.hide()
		
	if $VBoxContainer/HBoxATagsScenes.get_child_count() > 0:
		for child in $VBoxContainer/HBoxATagsScenes.get_children():
			child.queue_free()
		
	for tag in tagsarray:
		var new_tag = tag_scene.instantiate()
		new_tag.set_taglabel(tag)
		$VBoxContainer/HBoxATagsScenes.add_child(new_tag)

func set_new_units(tagsarray) -> void:
	if tagsarray.size() > 0:
		$VBoxContainer/HBoxATagsUnits.show()
	else:
		$VBoxContainer/HBoxATagsUnits.hide()
		
	if $VBoxContainer/HBoxATagsUnits.get_child_count() > 0:
		for child in $VBoxContainer/HBoxATagsUnits.get_children():
			child.queue_free()
		
	for tag in tagsarray:
		var new_tag = tag_scene.instantiate()
		new_tag.set_taglabel(tag)
		new_tag.set_taggray()
		$VBoxContainer/HBoxATagsUnits.add_child(new_tag)

func set_quest_description(desc) -> void:
	$VBoxContainer/QuestDescription.text = desc

func set_tag(tag) -> void:
	if tag == 'Combat':
		$VBoxContainer/HBoxATags/CombatTag.show()
		$VBoxContainer/HBoxATags/RPTag.hide()
		$"VBoxContainer/HBoxATags/Skill Tag".hide()
	elif tag == 'RP':
		$VBoxContainer/HBoxATags/CombatTag.hide()
		$VBoxContainer/HBoxATags/RPTag.show()
		$"VBoxContainer/HBoxATags/Skill Tag".hide()
	elif tag == 'Skill':
		$VBoxContainer/HBoxATags/CombatTag.hide()
		$VBoxContainer/HBoxATags/RPTag.hide()
		$"VBoxContainer/HBoxATags/Skill Tag".show()
	else:
		$VBoxContainer/HBoxATags/CombatTag.hide()
		$VBoxContainer/HBoxATags/RPTag.hide()
		$"VBoxContainer/HBoxATags/Skill Tag".hide()

func set_quest_texture(texture) -> void:
	$VBoxContainer/HBoxContainer/QuestTexture.texture = texture

func set_quest_reward(reward) -> void:
	$VBoxContainer/QuestReward.text = reward
	
func set_quest_time(time) -> void:
	$VBoxContainer/HBoxTags/LabelTime.text = time

func _on_button_pressed() -> void:
	visible = false
	#queue_free()
