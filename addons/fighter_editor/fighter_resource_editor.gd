@tool
extends EditorProperty


var picker := EditorResourcePicker.new()
var sub_inspector: EditorInspector = EditorInspector.create_default_inspector()
var panel := PanelContainer.new()
var is_expanded := false

func _init() -> void:
	picker.toggle_mode = true
	picker.editable = false
	add_child(picker)
	add_focusable(picker)
	sub_inspector.collapse_all_folding()
	
	panel.visible = false
	sub_inspector.visible = false
	sub_inspector.custom_minimum_size = Vector2(0, 200)
	sub_inspector.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.add_child(sub_inspector)
	
	add_child(panel)
	set_bottom_editor(panel)
	
	picker.resource_changed.connect(_on_resource_changed, CONNECT_DEFERRED)
	picker.resource_selected.connect(_on_resource_selected, CONNECT_DEFERRED)

func _update_property() -> void:
	if get_edited_object()[get_edited_property()] != "":
		var current_res: Resource = ResourceLoader.load(get_edited_object()[get_edited_property()] )
		picker.edited_resource = current_res
		
		if current_res && is_expanded:
			sub_inspector.edit(current_res)
		else:
			_set_expanded(false)

func _on_resource_changed(new_resource: Resource) -> void:
	emit_changed(get_edited_property(), new_resource.resource_path)
	if new_resource == null:
		_set_expanded(false)
	elif is_expanded:
		sub_inspector.edit(new_resource)

func _on_resource_selected(resource: Resource, inspect: bool) -> void:
	if inspect:
		EditorInterface.edit_resource(resource)
		return
	
	_set_expanded(!is_expanded)

func _set_expanded(expanded: bool) -> void:
	is_expanded = expanded && (picker.edited_resource != null)
	picker.set_toggle_pressed(is_expanded)
	panel.visible = is_expanded
	sub_inspector.visible = is_expanded
	
	if is_expanded:
		sub_inspector.edit(picker.edited_resource)
		set_bottom_editor(panel)
	else:
		sub_inspector.edit(null)
		set_bottom_editor(null)
