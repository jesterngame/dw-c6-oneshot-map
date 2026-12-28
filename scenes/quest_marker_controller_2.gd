extends Node2D


func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			var qmarker = ray_cast_check_for_marker()
			if qmarker != null:
				$"../CanvasLayer/questUI".show()
				$"../CanvasLayer/questUI".set_quest_name(qmarker.quest_name)
				$"../CanvasLayer/questUI".set_quest_description(qmarker.quest_description)
				$"../CanvasLayer/questUI".set_quest_texture(qmarker.quest_texture)
				$"../CanvasLayer/questUI".set_quest_reward(qmarker.quest_reward)
				$"../CanvasLayer/questUI".set_quest_time(qmarker.quest_time)
				$"../CanvasLayer/questUI".set_tag(qmarker.quest_type)
				$"../CanvasLayer/questUI".set_new_tags(qmarker.quest_additional)
				$"../CanvasLayer/questUI".set_new_units(qmarker.quest_enemies)
				

func ray_cast_check_for_marker():
	var space_state = get_world_2d().direct_space_state
	var parameters = PhysicsPointQueryParameters2D.new()
	parameters.position = get_global_mouse_position()
	parameters.collide_with_areas = true
	parameters.collision_mask = 1
	var results = space_state.intersect_point(parameters)
	if results.size() > 0:
		return results[0].collider.get_parent()
	return null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
