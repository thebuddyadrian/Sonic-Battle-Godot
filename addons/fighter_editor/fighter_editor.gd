@tool
class_name FighterEditor
extends EditorPlugin


const FighterBrainInspector = preload("uid://m7ktu7jm1d76")
const FighterActionInspector = preload("uid://cyq46bihk6h00")
const FighterDataInspector = preload("uid://bpsib8otk6o0q")


var fighter_brain_inspector: FighterBrainInspector
var fighter_action_inspector: FighterActionInspector
var fighter_data_inspector: FighterDataInspector


func _enter_tree() -> void:
	fighter_brain_inspector = FighterBrainInspector.new(self)
	fighter_data_inspector = FighterDataInspector.new(self)
	fighter_action_inspector = FighterActionInspector.new(self)
	add_inspector_plugin(fighter_brain_inspector)
	add_inspector_plugin(fighter_data_inspector)
	add_inspector_plugin(fighter_action_inspector)

func _exit_tree() -> void:
	if fighter_brain_inspector:
		remove_inspector_plugin(fighter_brain_inspector)
	if fighter_data_inspector:
		remove_inspector_plugin(fighter_data_inspector)
	if fighter_action_inspector:
		remove_inspector_plugin(fighter_action_inspector)

func _generate_script(fighter_action: FighterAction) -> void:
	var path: String = fighter_action.resource_path.get_basename()+".gd"
	var script: GDScript = GDScript.new()
	
	script.source_code = FileAccess.get_file_as_string("res://engine/script_templates/FighterAction/fighter_action_template.gd")
	
	var err := script.reload()
	if err != OK:
		push_error("Failed to compile generated script: " + str(err))
		return
	var save_err := ResourceSaver.save(script, path)
	if save_err != OK:
		push_error("Failed to save script file: " + str(save_err))
		return
	fighter_action.set_script(ResourceLoader.load(path))
	fighter_action.notify_property_list_changed()
	EditorInterface.edit_script(fighter_action.get_script())

func _open_script(script: Script) -> void:
	EditorInterface.edit_script(script)
