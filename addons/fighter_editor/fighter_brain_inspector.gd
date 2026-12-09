@tool
extends EditorInspectorPlugin

var _plugin: FighterEditor
const FighterResourceEditor = preload("uid://pww8ng8qu6m7")

func _init(plugin: FighterEditor) -> void:
	_plugin = plugin

func _can_handle(object: Object) -> bool:
	return object is FighterBrain

func _parse_property(object: Object, type: Variant.Type, name: String, hint_type: PropertyHint, hint_string: String, usage_flags: int, wide: bool) -> bool:
	if name == "fighter_data_path":
		if object.get(name) != '':
			var prop_editor := FighterResourceEditor.new()
			prop_editor.picker.edited_resource = ResourceLoader.load(object.get(name))
			add_property_editor(name, prop_editor, false, "Fighter Data")
			return true
	return false
