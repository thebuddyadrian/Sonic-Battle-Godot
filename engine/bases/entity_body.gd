class_name EntityBody extends RapierCharacterBody3D


@onready var center_point: Marker3D = $CenterPoint
@onready var collbox: CollisionShape3D = $Collbox
@onready var sprite: BattleAnimatedSprite3D = $SpriteAnchor/BillboardAnim
@onready var anim_player: NetworkAnimationPlayer = $NetworkAnimationPlayer

var on_floor: bool = false
var on_wall: bool = false
var on_ceil: bool = false

var snap_to_floor: bool = true

var global_facing_dir: float = 0.0
var global_facing_dir_h: float = 1.0
var frame: int = 0
var pause_frame: int = 0
var pause_dur: int = 0
var pause_pos: Vector3 = Vector3.ZERO
var pause_vel: Vector3 = Vector3.ZERO
var floor_normal: Vector3
var wall_normal: Vector3
var ceil_normal: Vector3

var cam: Camera3D
var cam_pivot: Node3D
var floor_collider: Node3D
var last_platform_transform: Transform3D = Transform3D.IDENTITY
var platform_velocity: Vector3 = Vector3.ZERO

signal pause_finished

func update(delta: float) -> void:
	var delta_frame: float = floorf(delta*60.0)
	if pause_dur == 0:
		frame += 1
	sprite.flipped = global_facing_dir_h <= 0.0

func update_freeze(delta: float) -> void:
	if pause_frame < pause_dur:
		global_position = pause_pos
		velocity = Vector3.ZERO
		pause_frame += 1
		anim_player.speed_scale = 0.0
	else:
		if pause_dur > 0:
			if pause_vel != Vector3.ZERO:
				velocity = pause_vel
				pause_vel = Vector3.ZERO
			pause_frame = 0
			pause_dur = 0
			anim_player.speed_scale = 1.0
			anim_player.advance(0.0)
			pause_finished.emit()

func fixed_move_and_slide(delta: float) -> bool:
	var was_on_floor: bool = on_floor
	var prev_platform: Node3D = floor_collider
	var collided: bool = false
	
	on_wall = false
	on_ceil = false
	wall_normal = Vector3.ZERO
	
	var push_collision: KinematicCollision3D = move_and_collide(Vector3.ZERO)
	global_position = global_position.snappedf(0.001)
	force_update_transform()
	if push_collision:
		collided = true
		var push_normal: Vector3 = push_collision.get_normal()
		
		if DetMath.angle_to_3d(push_normal, up_direction) > floor_max_angle:
			on_wall = true
			wall_normal = push_normal
			var pusher_vel: Vector3 = push_collision.get_collider_velocity()
			var push_speed: float = pusher_vel.dot(push_normal)
			if push_speed > 0.0:
				velocity += push_normal * push_speed
	
	platform_velocity = Vector3.ZERO
	if was_on_floor && is_instance_valid(prev_platform) && snap_to_floor:
		var current_transform: Transform3D = prev_platform.global_transform
		if current_transform != last_platform_transform:
			var local_pos: Vector3 = last_platform_transform.affine_inverse() * global_position
			var target_world_pos: Vector3 = current_transform * local_pos
			var platform_motion: Vector3 = target_world_pos - global_position
			
			platform_velocity = platform_motion/delta
			move_and_collide(platform_motion)
			global_position = global_position.snappedf(0.001)
			force_update_transform()
			
	if !snap_to_floor && was_on_floor && is_instance_valid(prev_platform):
		var current_transform: Transform3D = prev_platform.global_transform
		var local_pos: Vector3 = last_platform_transform.affine_inverse() * global_position
		var platform_motion: Vector3 = (current_transform * local_pos) - global_position
		velocity += platform_motion/delta
		
	on_floor = false
	floor_normal = Vector3.ZERO
	floor_collider = null
	
	var vertical_speed: float = velocity.dot(up_direction)
	var horizontal_vel: Vector3 = velocity - (up_direction * vertical_speed)
	var target_horiz_speed: float = horizontal_vel.length()
	var is_moving_horizontally: bool = target_horiz_speed > 0.01
	
	var motion: Vector3 = velocity * delta
	
	for i in range(max_slides):
		var collision: KinematicCollision3D = move_and_collide(motion)
		global_position = global_position.snappedf(0.001)
		force_update_transform()
		
		if !collision:
			break
			
		collided = true
		var normal: Vector3 = collision.get_normal()
		var remainder: Vector3 = collision.get_remainder()
		
		var floor_angle: float = DetMath.angle_to_3d(normal, up_direction)
		var ceiling_angle: float = DetMath.angle_to_3d(normal, -up_direction)
		
		if floor_angle <= floor_max_angle:
			on_floor = true
			floor_normal = normal
			floor_collider = collision.get_collider() as Node3D
			
			if !is_moving_horizontally:
				velocity = Vector3.ZERO
				break
			else:
				var rem_len: float = remainder.length()
				motion = remainder.slide(normal)
				velocity = horizontal_vel
				
				if floor_constant_speed && motion.length_squared() > 0.001:
					motion = motion.normalized() * rem_len
				
		elif ceiling_angle <= floor_max_angle:
			on_ceil = true
			ceil_normal = normal
			motion = remainder.slide(normal)
			velocity = velocity.slide(normal)
			
		else:
			on_wall = true
			wall_normal = normal
			motion = remainder.slide(normal)
			velocity = velocity.slide(normal)
			
			var collider_vel: Vector3 = collision.get_collider_velocity()
			var push_speed: float = collider_vel.dot(normal)
			if push_speed > 0.0:
				velocity += normal * push_speed
				motion += normal * push_speed * delta
			
		if motion.length_squared() < 0.001:
			break
			
	if was_on_floor && !on_floor && snap_to_floor && floor_snap_length > 0.0:
		var snap_motion: Vector3 = -up_direction * floor_snap_length
		var snap_collision: KinematicCollision3D = move_and_collide(snap_motion, true)
		
		if snap_collision:
			var snap_normal: Vector3 = snap_collision.get_normal()
			if DetMath.angle_to_3d(snap_normal, up_direction) <= floor_max_angle:
				move_and_collide(snap_collision.get_travel())
				global_position = global_position.snappedf(0.001)
				force_update_transform()
				on_floor = true
				floor_normal = snap_normal
				floor_collider = snap_collision.get_collider() as Node3D
				collided = true
				
	if on_floor && is_instance_valid(floor_collider):
		last_platform_transform = floor_collider.global_transform
	else:
		last_platform_transform = Transform3D.IDENTITY
		
	return collided

func get_forward() -> Vector3:
	return Basis(Vector3.UP, global_facing_dir).x

func get_cam_forward() -> Vector3:
	var forward: Vector3 = cam.global_basis.z
	forward.x = 0.0
	forward.y = 0.0
	return forward.normalized()

func get_cam_right() -> Vector3:
	var right: Vector3 = cam.global_basis.x
	right.y = 0.0
	right.z = 0.0
	return right.normalized()

func get_center() -> Vector3:
	return center_point.global_position

func update_facing_dir(direction: Vector3) -> void:
	var target_dir: float = DetMath.signed_angle_to_3d(Vector3.RIGHT, direction, Vector3.UP)
	global_facing_dir = target_dir
	var dir_x: float = DetMath._math.cos(fposmod((cam.global_rotation.y - global_facing_dir), 2*PI))
	if absf(dir_x) > 0.1:
		global_facing_dir_h = signf(DetMath._math.cos(global_facing_dir))

func move_center_to_point(point: Vector3, collide: bool = false) -> void:
	var target_pos: Vector3 = point-center_point.position
	velocity = 60.0*(target_pos-global_position)
	if collide:
		move_and_collide(velocity)

#func _on_reflect(reflector: ReflectorArea, reflector_data: ReflectorData) -> void:
	#pass
