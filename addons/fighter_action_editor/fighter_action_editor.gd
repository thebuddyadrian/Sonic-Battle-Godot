@tool
class_name FighterActionEditor
extends EditorPlugin


func _enter_tree() -> void:
	pass

func _exit_tree() -> void:
	pass

func _generate_script(path: String, code: String) -> void:
	var script: GDScript = GDScript.new()
	script.source_code = FileAccess.get_file_as_string("res://engine/script_templates/FighterAction/fighter_action_template.gd")
	
	var err := script.reload()
	if err != OK:
		push_error("Failed to compile generated script: " + str(err))
		return
		
	var save_err := ResourceSaver.save(script, path)
	if save_err != OK:
		push_error("Failed to save script file: " + str(save_err))
