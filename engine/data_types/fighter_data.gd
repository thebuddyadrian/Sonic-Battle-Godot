@tool
class_name FighterData extends Resource

@export var display_name: String
@export_group("Icons")
@export_file var portrait_path: String
@export_file var life_icon_path: String

#Animations
@export_group("Animations", "anim_")
@export_subgroup("Ground", "anim_")
@export var anim_idle: AnimationLibrary
@export var anim_walk: AnimationLibrary
@export var anim_turn: AnimationLibrary
@export var anim_stop: AnimationLibrary
@export var anim_land: AnimationLibrary
@export_subgroup("Aerial", "anim_")
@export var anim_jump: AnimationLibrary
@export var anim_chase: AnimationLibrary
@export_subgroup("Aerial/Fall", "anim_fal_")
@export var anim_fal_nrm: AnimationLibrary
@export var anim_fal_fre: AnimationLibrary
@export_subgroup("Defense", "anim_")
@export var anim_guard: AnimationLibrary
@export var anim_heal: AnimationLibrary
@export_subgroup("Defense/Dodge", "anim_dge_")
@export var anim_dge_spt: AnimationLibrary
@export var anim_dge_fwd: AnimationLibrary
@export var anim_dge_bak: AnimationLibrary
@export var anim_dge_air: AnimationLibrary
@export_subgroup("Damage", "anim_")
@export var anim_faint: AnimationLibrary
@export_subgroup("Damage/Stun", "anim_stun_")
@export var anim_stun_light: AnimationLibrary
@export var anim_stun_heavy: AnimationLibrary
@export var anim_stun_upper: AnimationLibrary
@export var anim_stun_grab: AnimationLibrary
@export var anim_stun_recoil: AnimationLibrary
@export_subgroup("Damage/Crash", "anim_crash_")
@export var anim_crash_floor: AnimationLibrary
@export var anim_crash_wall: AnimationLibrary
@export_subgroup("Getup", "anim_gtp_")
@export var anim_gtp_ntl: AnimationLibrary
@export var anim_gtp_fwd: AnimationLibrary
@export var anim_gtp_bak: AnimationLibrary
@export var anim_gtp_atk: AnimationLibrary
@export_subgroup("Tech", "anim_tec_")
@export var anim_tec_gnd: AnimationLibrary
@export var anim_tec_ntl: AnimationLibrary
@export var anim_tec_fwd: AnimationLibrary
@export var anim_tec_bak: AnimationLibrary
@export var anim_tec_wal: AnimationLibrary

#Ground
@export_group("Ground")
@export_subgroup("Walk", "walk")
@export var walk_speed: float = 10.0
@export var walk_acceleration: float = 2.0
@export var walk_deceleration: float = 3.0
@export var walk_start_frames: int = 5
@export var walk_start_acceleration: float = 0.2
@export var walk_start_speed: float = 4.0
@export var walk_stop_frames: int = 14
@export_subgroup("Turn", "turn")
@export var turn_idle_frames: int = 9
@export var turn_walk_frames: int = 20
@export_subgroup("Land", "land")
@export var land_soft_lag: int = 4
@export var land_hard_lag: int = 20
@export var land_deceleration: float = 0.5

#Air
@export_group("Air")
@export_subgroup("Movement", "air")
@export var air_speed: float = 8.0
@export var air_acceleration: float = 1.0
@export var air_deceleration: float = 0.2
@export_subgroup("Jump", "jump")
@export_subgroup("Jump/Squat", "jump_squat")
@export var jump_squat_frames: int = 3
@export var jump_squat_deceleration: float = 0.05
@export_subgroup("Jump/Short", "jump_short")
@export_custom(PROPERTY_HINT_NONE, "suffix:m") var jump_short_height: float = 3.0
@export_custom(PROPERTY_HINT_RANGE, "0,1,1,or_greater,hide_slider,suffix:f") var jump_short_frames_to_peak: int = 20
@export_subgroup("Jump/Full", "jump_full")
@export_custom(PROPERTY_HINT_NONE, "suffix:m") var jump_full_height: float = 5.0
@export_custom(PROPERTY_HINT_RANGE, "0,1,1,or_greater,hide_slider,suffix:f") var jump_full_frames_to_peak: int = 30
@export_subgroup("Fall", "fall")
@export_custom(PROPERTY_HINT_RANGE, "0,1,1,or_greater,hide_slider,suffix:f") var fall_frames_to_descent: int = 25
@export_custom(PROPERTY_HINT_RANGE, "0,1,1,or_greater,hide_slider,suffix:f") var fall_fast_frames_to_descent: int = 15
@export_custom(PROPERTY_HINT_NONE, "suffix:m/s") var fall_max_speed: float = 25.0
@export_custom(PROPERTY_HINT_NONE, "suffix:m/s") var fall_fast_max_speed: float = 40.0

#Guard
@export_group("Guard", "guard")
@export var guard_startup_frames: int = 2
@export var guard_parry_frames: int = 5
@export var guard_drop_frames: int = 7
@export var guard_max_health: float = 100.0
@export var guard_decay_rate: float = 10.0
@export var guard_restore_rate: float = 20.0
@export var guard_cooldown: int = 60

#Heal
@export_group("Heal", "heal")
@export var heal_hp_rate: float = 5.0
@export var heal_hg_rate: float = 2.0
@export_custom(PROPERTY_HINT_RANGE, "0,1,1,or_greater,hide_slider,suffix:f") var heal_startup_frames: int = 10
@export_custom(PROPERTY_HINT_RANGE, "0,1,1,or_greater,hide_slider,suffix:f") var heal_endlag_frames: int = 15

#Dodge
@export_group("Dodge", "dge")
@export_subgroup("Spot", "dge_spt")
@export var dge_spt_startup_frames: int = 2
@export var dge_spt_active_frames: int = 12
@export var dge_spt_endlag_frames: int = 6
@export var dge_spt_penalty: float = 0.24
@export var dge_spt_max_penalty: float = 1.2
@export_subgroup("Forward", "dge_fwd")
@export var dge_fwd_distance: float = 3.0
@export var dge_fwd_startup_frames: int = 4
@export var dge_fwd_active_frames: int = 8
@export var dge_fwd_endlag_frames: int = 12
@export var dge_fwd_penalty: float = 0.21
@export var dge_fwd_max_penalty: float = 0.84
@export_subgroup("Backward", "dge_bak")
@export var dge_bak_distance: float = 4.5
@export var dge_bak_startup_frames: int = 5
@export var dge_bak_active_frames: int = 12
@export var dge_bak_endlag_frames: int = 15
@export var dge_bak_penalty: float = 0.34
@export var dge_bak_max_penalty: float = 1.0

#Tech
@export_group("Tech", "tech")
@export_subgroup("Neutral", "tech_neutral")
@export var tech_neutral_duration: int = 25
@export var tech_neutral_invincibility: int = 20
@export_subgroup("Roll", "tech_roll")
@export var tech_roll_duration: int = 35
@export var tech_roll_invincibility: int = 20
@export var tech_roll_distance: float = 20.0

#Combat
@export_group("Combat", "combat")
@export_range(100.0, 2500.0, 1.0, "hide_control") var combat_max_hp: float = 300.0
@export_range(100.0, 300.0, 1.0, "hide_control") var combat_max_hg: float = 100.0
@export_range(1.0, 100.0, 1.0, "or_greater", "hide_control") var combat_atk: float = 100.0
@export_range(1.0, 100.0, 1.0, "or_greater", "hide_control") var combat_def: float = 100.0
@export var combat_weight: float = 100.0
@export var combat_base_hurtbox: HurtboxData

#Actions
@export_group("Actions", "act")
#region MOVEMENT
@export_subgroup("Dash", "act_dsh")
@export_file("*.tres") var act_dsh_gnd: String:
	set(value):
		act_dsh_gnd = value
		notify_property_list_changed()
@export_file("*.tres") var act_dsh_air: String:
	set(value):
		act_dsh_air = value
		notify_property_list_changed()
#endregion
#region GROUND ATTACKS
@export_subgroup("Attacks")
@export_subgroup("Attacks/Ground")
@export_subgroup("Attacks/Ground/Neutral", "act_atk_nt")
@export_file("*.tres") var act_atk_nt1: String:
	set(value):
		act_atk_nt1 = value
		notify_property_list_changed()
@export_file("*.tres") var act_atk_nt2: String:
	set(value):
		act_atk_nt2 = value
		notify_property_list_changed()
@export_file("*.tres") var act_atk_nt3: String:
	set(value):
		act_atk_nt3 = value
		notify_property_list_changed()
@export_subgroup("Attacks/Ground/Forward", "act_atk_fw")
@export_file("*.tres") var act_atk_fwl: String:
	set(value):
		act_atk_fwl = value
		notify_property_list_changed()
	get():
		return act_atk_fwh if !act_atk_fwl else act_atk_fwl
@export_file("*.tres") var act_atk_fwh: String:
	set(value):
		act_atk_fwh = value
		notify_property_list_changed()
@export_subgroup("Attacks/Ground/Upper", "act_atk_up")
@export_file("*.tres") var act_atk_upl: String:
	set(value):
		act_atk_upl = value
		notify_property_list_changed()
	get():
		return act_atk_uph if !act_atk_upl else act_atk_upl
@export_file("*.tres") var act_atk_uph: String:
	set(value):
		act_atk_uph = value
		notify_property_list_changed()
@export_subgroup("Attacks/Ground/Dash", "act_atk_dsh")
@export_file("*.tres") var act_atk_dsh: String:
	set(value):
		act_atk_dsh = value
		notify_property_list_changed()
#endregion
#region AIR ATTACKS
@export_subgroup("Attacks/Air", "act_atk_ar")
@export_file("*.tres") var act_atk_arn: String:
	set(value):
		act_atk_arn = value
		notify_property_list_changed()
@export_file("*.tres") var act_atk_arf: String:
	set(value):
		act_atk_arf = value
		notify_property_list_changed()
	get():
		return act_atk_arn if !act_atk_arf else act_atk_arf
@export_file("*.tres") var act_atk_aru: String:
	set(value):
		act_atk_aru = value
		notify_property_list_changed()
	get():
		return act_atk_arn if !act_atk_aru else act_atk_aru
@export_file("*.tres") var act_atk_ard: String:
	set(value):
		act_atk_ard = value
		notify_property_list_changed()
	get():
		return act_atk_arn if !act_atk_ard else act_atk_ard
@export_subgroup("Attacks/Dunk", "act_atk_dnk")
@export_file("*.tres") var act_atk_dnk: String:
	set(value):
		act_atk_dnk = value
		notify_property_list_changed()
#endregion
#region GROUND SPECIALS
@export_subgroup("Specials")
@export_subgroup("Specials/Ground")
@export_subgroup("Specials/Ground/Shot", "act_sht_gn")
@export_file("*.tres") var act_sht_gnn: String:
	set(value):
		act_sht_gnn = value
		notify_property_list_changed()
@export_file("*.tres") var act_sht_gnf: String:
	set(value):
		act_sht_gnf = value
		notify_property_list_changed()
	get():
		return act_sht_gnn if !act_sht_gnf else act_sht_gnf
@export_file("*.tres") var act_sht_gnu: String:
	set(value):
		act_sht_gnu = value
		notify_property_list_changed()
	get():
		return act_sht_gnn if !act_sht_gnu else act_sht_gnu
@export_subgroup("Specials/Ground/Power", "act_pwr_gn")
@export_file("*.tres") var act_pwr_gnn: String:
	set(value):
		act_pwr_gnn = value
		notify_property_list_changed()
@export_file("*.tres") var act_pwr_gnf: String:
	set(value):
		act_pwr_gnf = value
		notify_property_list_changed()
	get():
		return act_pwr_gnn if !act_pwr_gnf else act_pwr_gnf
@export_file("*.tres") var act_pwr_gnu: String:
	set(value):
		act_pwr_gnu = value
		notify_property_list_changed()
	get():
		return act_pwr_gnn if !act_pwr_gnu else act_pwr_gnu
@export_subgroup("Specials/Ground/Trap", "act_trp_gn")
@export_file("*.tres") var act_trp_gnn: String:
	set(value):
		act_trp_gnn = value
		notify_property_list_changed()
@export_file("*.tres") var act_trp_gnf: String:
	set(value):
		act_trp_gnf = value
		notify_property_list_changed()
	get():
		return act_trp_gnn if !act_trp_gnf else act_trp_gnf
@export_file("*.tres") var act_trp_gnu: String:
	set(value):
		act_trp_gnu = value
		notify_property_list_changed()
	get():
		return act_trp_gnn if !act_trp_gnu else act_trp_gnu
#endregion
#region AIR SPECIALS
@export_subgroup("Specials/Air")
@export_subgroup("Specials/Air/Shot", "act_sht_ar")
@export_file("*.tres") var act_sht_arn: String:
	set(value):
		act_sht_arn = value
		notify_property_list_changed()
@export_file("*.tres") var act_sht_arf: String:
	set(value):
		act_sht_arf = value
		notify_property_list_changed()
	get():
		return act_sht_arn if !act_sht_arf else act_sht_arf
@export_file("*.tres") var act_sht_aru: String:
	set(value):
		act_sht_aru = value
		notify_property_list_changed()
	get():
		return act_sht_arn if !act_sht_aru else act_sht_aru
@export_subgroup("Specials/Air/Power", "act_pwr_ar")
@export_file("*.tres") var act_pwr_arn: String:
	set(value):
		act_pwr_arn = value
		notify_property_list_changed()
@export_file("*.tres") var act_pwr_arf: String:
	set(value):
		act_pwr_arf = value
		notify_property_list_changed()
	get():
		return act_pwr_arn if !act_pwr_arf else act_pwr_arf
@export_file("*.tres") var act_pwr_aru: String:
	set(value):
		act_pwr_aru = value
		notify_property_list_changed()
	get():
		return act_pwr_arn if !act_pwr_aru else act_pwr_aru
@export_subgroup("Specials/Air/Trap", "act_trp_ar")
@export_file("*.tres") var act_trp_arn: String:
	set(value):
		act_trp_arn = value
		notify_property_list_changed()
@export_file("*.tres") var act_trp_arf: String:
	set(value):
		act_trp_arf = value
		notify_property_list_changed()
	get():
		return act_trp_arn if !act_trp_arf else act_trp_arf
@export_file("*.tres") var act_trp_aru: String:
	set(value):
		act_trp_aru = value
		notify_property_list_changed()
	get():
		return act_trp_arn if !act_trp_aru else act_trp_aru
#endregion
#region DEFENSE SPECIALS
@export_subgroup("Specials/Defense", "act_")
@export_file("*.tres") var act_sht_def: String:
	set(value):
		act_sht_def = value
		notify_property_list_changed()
	get():
		return act_sht_gnn if !act_sht_def else act_sht_def
@export_file("*.tres") var act_pwr_def: String:
	set(value):
		act_pwr_def = value
		notify_property_list_changed()
	get():
		return act_pwr_gnn if !act_pwr_def else act_pwr_def
@export_file("*.tres") var act_trp_def: String:
	set(value):
		act_trp_def = value
		notify_property_list_changed()
	get():
		return act_trp_gnn if !act_trp_def else act_trp_def
#endregion
#region GRABS
@export_subgroup("Grabs", "act_grb")
@export_file("*.tres") var act_grb_idl: String:
	set(value):
		act_grb_idl = value
		notify_property_list_changed()
@export_file("*.tres") var act_grb_dsh: String:
	set(value):
		act_grb_dsh = value
		notify_property_list_changed()
	get():
		return act_grb_idl if !act_grb_dsh else act_grb_dsh
@export_file("*.tres") var act_grb_pvt: String:
	set(value):
		act_grb_pvt = value
		notify_property_list_changed()
	get():
		return act_grb_idl if !act_grb_pvt else act_grb_pvt
#endregion
#region THROWS
@export_subgroup("Throws", "act_thw")
@export_file("*..tres") var act_thw_fwd: String:
	set(value):
		act_thw_fwd = value
		notify_property_list_changed()
@export_file("*.tres") var act_thw_bak: String:
	set(value):
		act_thw_bak = value
		notify_property_list_changed()
@export_file("*.tres") var act_thw_upr: String:
	set(value):
		act_thw_upr = value
		notify_property_list_changed()
@export_file("*.tres") var act_thw_dwn: String:
	set(value):
		act_thw_dwn = value
		notify_property_list_changed()
#endregion


func get_walk_accel_amount() -> float:
	return (Globals.FPS*walk_acceleration)/walk_speed

func get_walk_decel_amount() -> float:
	return (Globals.FPS*walk_deceleration)/walk_speed

func get_air_accel_amount() -> float:
	return (Globals.FPS*air_acceleration)/air_speed

func get_air_decel_amount() -> float:
	return (Globals.FPS*air_deceleration)/air_speed

static func get_accel_amount(acceleration: float, speed: float) -> float:
	return (Globals.FPS*acceleration)/speed

func get_full_jump_force() -> float:
	return (2.0*jump_full_height)/(jump_full_frames_to_peak/Globals.FPS)

func get_full_jump_gravity() -> float:
	var time_to_peak: float = jump_full_frames_to_peak/Globals.FPS
	return (-2.0*jump_full_height)/(time_to_peak**2.0)

func get_short_jump_force() -> float:
	return (2.0*jump_short_height)/(jump_short_frames_to_peak/Globals.FPS)

func get_short_jump_gravity() -> float:
	var time_to_peak: float = jump_short_frames_to_peak/Globals.FPS
	return (-2.0*jump_short_height)/(time_to_peak**2.0)

func get_fall_gravity() -> float:
	var time_to_descent: float = fall_frames_to_descent/Globals.FPS
	return (-2.0*jump_full_height)/(time_to_descent**2.0)

func get_fast_fall_gravity() -> float:
	var time_to_descent: float = fall_fast_frames_to_descent/Globals.FPS
	return (-2.0*jump_full_height)/(time_to_descent**2.0)

static func get_gravity(height: float, frames_to_descent: float) -> float:
	var time_to_descent: float = (2.0*frames_to_descent)/Globals.FPS
	return (-2.0*height)/(time_to_descent**2.0)

static func get_jump_force(height: float, frames_to_apex: float) -> float:
	var time_to_apex: float = (2.0*frames_to_apex)/Globals.FPS
	return (2.0*height)/(time_to_apex)
