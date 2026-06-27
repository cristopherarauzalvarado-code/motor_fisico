extends CanvasLayer

func set_tower_preview(tower_type, mouse_position):
	var drag_tower = load("res://Assets/Towers/" + tower_type + ".tscn").instance()
	drag_tower.set_name("DragTower")
	
	# Create a Control node to hold the drag_tower
	var control = Control.new()
	control.add_child(drag_tower, true)  # Add drag_tower as a child of the control
	control.rect_position = mouse_position  # Position the control at the mouse position
	control.set_name("TowerPreview")
	add_child(control, true)  # Add the control to the CanvasLayer
