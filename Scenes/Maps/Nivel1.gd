extends  Node2D

var map_node

var build_mode=false
var build_valid=false
var build_location 
var build_type 

func _ready():
	var map_node = get_node("TileMap")
	for i in get_tree().get_nodes_in_group("build_buttons"):
		i.connect("pressed", self, "initiate_build_mode", [i.name])

func _process(delta): 
	pass
 

func _unhandled_input(event):
	pass

func initiate_build_mode(tower_type):
	build_mode= true
	get_node("UI").set_tower_preview(tower_type, get_global_mouse_position())
