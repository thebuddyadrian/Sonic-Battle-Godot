@tool
extends EditorInspectorPlugin

var _plugin: FighterEditor

func _init(plugin: FighterEditor) -> void:
	_plugin = plugin

func _can_handle(object: Object) -> bool:
	return object is FighterAction

func _parse_begin(object: Object) -> void:
	if object is FighterAction:
		var path: String = object.resource_path.get_basename()+".gd"
		if FileAccess.file_exists(path):
			var btn := Button.new()
			btn.text = "Open Script"
			btn.pressed.connect(_plugin._open_script.bind(object.get_script()))
			add_custom_control(btn)
		else:
			var btn := Button.new()
			btn.text = "Generate Script"
			btn.pressed.connect(_plugin._generate_script.bind(object))
			add_custom_control(btn)
