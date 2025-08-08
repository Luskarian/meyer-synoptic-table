extends GraphNode

@export var _base = false
var _child_array : Array[Node] = []

var _nodedict : Dictionary = {}

func _setup(nodedict : Dictionary) -> void:
	_nodedict = nodedict
	title = _nodedict["name"]

func _validate_children():
	var new_array : Array[Node] = []
	for i in _child_array:
		if is_instance_valid(i):
			new_array.append(i)
	_child_array = new_array

func _add_child_node(node: Node) -> void:
	_validate_children()
	_child_array.append(node)
	node.position_offset = position_offset + Vector2(350, (_child_array.size() - 1) * 140)

func _on_resize_request(new_size: Vector2) -> void:
	size = new_size

func _on_delete_request() -> void:
	_validate_children()
	for i in _child_array:
		i._on_delete_request()
	
	if _base:
		return
	
	queue_free()
