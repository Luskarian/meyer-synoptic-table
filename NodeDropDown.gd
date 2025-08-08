extends OptionButton

var _parent
var _options : Array[String] = []

func _setup(parent : Control, dict : Dictionary) -> void:
	_parent = parent
	
	add_item(dict["name"], 0)
	set_item_disabled(0, true)
	
	_options = dict["end"]
	for i in range(_options.size()):
		if _options[i][0] == "[":
			add_item(_options[i], i)
			set_item_disabled(i+1, true)
		else:
			add_item(_options[i], i)

func _on_mouse_exited() -> void:
	if not Rect2(Vector2(), size).has_point(get_local_mouse_position()):
		pass

func _input(event):
	if event.is_action_pressed("LMB") && !Rect2(Vector2(), size).has_point(get_local_mouse_position()):
		queue_free()

func _on_item_selected(index: int) -> void:
	_parent._create_node(get_item_text(index))
	queue_free()
