extends FighterAction

var uses: int = 0

func wake() -> void:
	super()
	brain.anim_player.animation_set_next(&"dsh_air/start", &"dsh_air/loop")

func start(old_state: int) -> void:
	super(old_state)
	brain.velocity.x = RapierMath3D.sin(brain.global_facing_dir)*15.0
	brain.velocity.z = RapierMath3D.cos(brain.global_facing_dir)*15.0
	brain.velocity.y = 5.0
	brain.play_anim(&"dsh_air/start", true)
	uses += 1

func update(delta: float) -> void:
	sm.input_fast_fall()
	
	if brain.attack_buffer > 0:
		if brain.buffered_attack_input_data.type == FighterBrain.AttackType.SPL:
			if brain.frame >= 8:
				if sm.input_attack(
					sm.get_special(FighterBrain.SpecialVariant.AIR, FighterBrain.AttackInput.NTL),
					sm.get_special(FighterBrain.SpecialVariant.AIR, FighterBrain.AttackInput.FWD),
					sm.get_special(FighterBrain.SpecialVariant.AIR, FighterBrain.AttackInput.BAK)
					): return
		else:
			if brain.frame >= 20:
				if sm.input_attack(
					sm.states.ATK_ARN,
					sm.states.ATK_ARF,
					sm.states.ATK_ARU
					): return
			elif brain.frame >= 2.0:
				if sm.input_attack(
					sm.states.ATK_ARA,
					sm.states.ATK_ARA,
					sm.states.ATK_ARA
					): return
	if brain.frame >= 30:
		sm.change_state(sm.states.AIR)
		return
	if brain.frame >= 7 || brain.fast_falling:
		if brain.fast_falling:
			brain.apply_gravity(delta, data.get_fast_fall_gravity(), data.fall_fast_max_speed)
		else:
			brain.apply_gravity(delta, data.get_fall_gravity(), data.fall_max_speed)
		brain.velocity.x = move_toward(brain.velocity.x, 0.0, delta)
		brain.velocity.z = move_toward(brain.velocity.z, 0.0, delta)
	if brain.on_floor && brain.frame >= 12:
		brain.land(15, 2.5)

func end(new_state: int) -> void:
	super(new_state)
	if new_state == sm.states.LND && brain.fast_falling:
		brain.fast_falling = false

func can_enter() -> bool:
	return uses == 0

func get_synced_properties() -> Array[String]:
	return super()+["uses"]

func on_land() -> void:
	uses = 0
