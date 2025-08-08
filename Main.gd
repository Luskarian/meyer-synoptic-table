extends Control

var dropdown = preload("res://NodeDropDown.tscn")

var sgn = preload("res://SimpleGraphNode.tscn")
var selected_node : Node = null

@onready var nodedict = $NodeDict

func _ready() -> void:
	var node = $GraphEdit/Zufechten
	node._setup(nodedict._zufechten_dict)
	selected_node = node

func _input(event):
	if event.is_action_pressed("RMB"):
		_on_add_node_pressed()
	elif event.is_action_pressed("Delete"):
		_on_remove_node_pressed()

func _on_add_node_pressed() -> void:
	if selected_node == null:
		return
	
	var popup = dropdown.instantiate()
	$GraphEdit.add_child(popup)
	popup.position = get_viewport().get_mouse_position()
	popup._setup(self, selected_node._nodedict)

func _create_node(node_type : String) -> void:
	var node = sgn.instantiate()
	$GraphEdit.add_child(node)
	$GraphEdit.connect_node(selected_node.name, 0, node.name, 0)
	selected_node._add_child_node(node)
	
	node._setup(nodedict._get_dict(node_type))

func _on_add_node_2_pressed() -> void:
	pass # Replace with function body.

func _on_remove_node_pressed() -> void:
	if selected_node == null:
		return
	
	selected_node._on_delete_request()
	if !selected_node._base:
		selected_node = null

func _on_graph_edit_node_deselected(node: Node) -> void:
	selected_node = null

func _on_graph_edit_node_selected(node: Node) -> void:
	selected_node = node
