class_name FighterAction extends Resource


var brain: FighterBrain:
	set(value):
		brain = value
		if brain.data:
			data = brain.data
			sm = brain.sm

var data: FighterData
var sm: FighterStateMachine


@export var anim_lib: AnimationLibrary

@export var hitbox_groups: Dictionary[StringName, HitboxGroup]
@export var hurtbox_datas: Dictionary[StringName, HurtboxData]
@export var grabbox_datas: Dictionary[StringName, GrabboxData]
@export var guardbox_datas: Dictionary[StringName, GuardboxData]

var hitboxes: Dictionary[StringName, PackedScene]
var hurtboxes: Dictionary[StringName, PackedScene]
var grabboxes: Dictionary[StringName, PackedScene]
var guardboxes: Dictionary[StringName, PackedScene]

var active_hitboxes: Array[NodePath]
var active_hurtboxes: Array[NodePath]
var active_grabboxes: Array[NodePath]
var active_guardboxes: Array[NodePath]

func wake() -> void:
	if anim_lib != null:
		if !brain.anim_player.has_animation_library(resource_path.get_file().get_basename()):
			brain.anim_player.add_animation_library(resource_path.get_file().get_basename(), anim_lib)
	for hitbox_group in hitbox_groups:
		for hitbox_data in hitbox_groups[hitbox_group].hitboxes:
			var hitbox: HitboxArea = HitboxArea.new(hitbox_data, brain, hitbox_groups[hitbox_group])
			var scene: PackedScene = PackedScene.new()
			scene.pack(hitbox)
			hitboxes["%s/%s" % [hitbox_group, hitbox_groups[hitbox_group].hitboxes.find(hitbox_data)]] = scene
	for hurtbox_data in hurtbox_datas:
		var hurtbox: HurtboxArea = HurtboxArea.new(hurtbox_datas[hurtbox_data], brain)
		var scene: PackedScene = PackedScene.new()
		scene.pack(hurtbox)
		hurtboxes[hurtbox_data] = scene
	for grabbox_data in grabbox_datas:
		var grabbox: GrabboxArea = GrabboxArea.new(grabbox_datas[grabbox_data], brain)
		var scene: PackedScene = PackedScene.new()
		scene.pack(grabbox)
		grabboxes[grabbox_data] = scene
	for guardbox_data in guardbox_datas:
		var guardbox: GuardboxArea = GuardboxArea.new(guardbox_datas[guardbox_data], brain)
		var scene: PackedScene = PackedScene.new()
		scene.pack(guardbox)
		guardboxes[guardbox_data] = scene

func start(old_state: int) -> void:
	for hitbox_group in hitbox_groups:
		hitbox_groups[hitbox_group].hit_log.clear_log()

func update(delta: float) -> void:
	clean_null_boxes()

func end(new_state: int) -> void:
	for hitbox_path in active_hitboxes:
		var hitbox: HitboxArea = brain.get_node_or_null(hitbox_path)
		if hitbox != null:
			hitbox.deactivate()
	for hurtbox_path in active_hurtboxes:
		var hurtbox: HurtboxArea = brain.get_node_or_null(hurtbox_path)
		if hurtbox != null:
			hurtbox.deactivate()
	for grabbox_path in active_grabboxes:
		var grabbox: GrabboxArea = brain.get_node_or_null(grabbox_path)
		if grabbox != null:
			grabbox.deactivate()
	for guardbox_path in active_guardboxes:
		var guardbox: GuardboxArea = brain.get_node_or_null(guardbox_path)
		if guardbox != null:
			guardbox.deactivate()
	clean_null_boxes()
	#if !brain.hurtbox.is_inside_tree():
		#brain.hurtbox.activate()

func get_synced_properties() -> Array[String]:
	return ["active_hitboxes", "active_hurtboxes", "active_grabboxes", "active_guardboxes"]

func can_enter() -> bool:
	return true

func activate_hitbox(hitbox_name: String, add_data: Dictionary = {}) -> void:
	var node := SyncManager.spawn("Hitbox", brain.spawn_parent, hitboxes[hitbox_name], add_data)
	node.add_to_group("network_sync")
	active_hitboxes.append(node.get_path())

func activate_hurtbox(hurtbox_name: String, add_data: Dictionary = {}) -> void:
	var node := SyncManager.spawn("Hurtbox", brain.spawn_parent, hurtboxes[hurtbox_name], add_data)
	node.add_to_group("network_sync")
	active_hurtboxes.append(node.get_path())

func activate_grabbox(grabbox_name: String, add_data: Dictionary = {}) -> void:
	var node := SyncManager.spawn("Grabbox", brain.spawn_parent, grabboxes[grabbox_name], add_data)
	node.add_to_group("network_sync")
	active_grabboxes.append(node.get_path())

func activate_guardbox(guardbox_name: String, add_data: Dictionary = {}) -> void:
	var node := SyncManager.spawn("Guardbox", brain.spawn_parent, guardboxes[guardbox_name], add_data)
	node.add_to_group("network_sync")
	active_guardboxes.append(node.get_path())

func clean_null_boxes() -> void:
	active_hitboxes = active_hitboxes.filter(func(node_path): return brain.get_node_or_null(node_path) != null).duplicate()
	active_hurtboxes = active_hurtboxes.filter(func(node_path): return brain.get_node_or_null(node_path) != null).duplicate()
	active_grabboxes = active_grabboxes.filter(func(node_path): return brain.get_node_or_null(node_path) != null).duplicate()
	active_guardboxes = active_guardboxes.filter(func(node_path): return brain.get_node_or_null(node_path) != null).duplicate()
