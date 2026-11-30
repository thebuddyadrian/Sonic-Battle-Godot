class_name EntityBody extends RapierCharacterBody3D


@onready var center_point: Marker3D = $CenterPoint
@onready var collbox: CollisionShape3D = $Collbox
@onready var sprite: BattleAnimatedSprite3D = $SpriteAnchor/BillboardAnim
@onready var anim_player: AnimationPlayer = $AnimationPlayer

var on_floor: bool = false
var on_wall: bool = false
var on_ceil: bool = false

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

func network_move_and_slide(delta: float, cycles: int = 6) -> void:
	var was_on_floor: bool = on_floor
	var collided_with_floor: bool = false
	var collided_with_wall: bool = false
	var collided_with_ceil: bool = false
	var collision: KinematicCollision3D
	var motion: Vector3
	motion = velocity * delta
	for i in range(cycles):
		force_update_transform()
		collision = move_and_collide(motion)
		if collision:
			var normal: Vector3 = collision.get_normal()
			if DetMath.angle_to_3d(normal, up_direction) <= floor_max_angle:
				collided_with_floor = true
				floor_normal = normal
			elif DetMath.angle_to_3d(normal, -up_direction) <= floor_max_angle:
				collided_with_ceil = true
				ceil_normal = normal
			else:
				collided_with_wall = true
				wall_normal = normal
			velocity = velocity.slide(normal)
			motion = collision.get_remainder().slide(normal)
		else:
			break
	move_and_collide(motion)
	global_position = global_position.snappedf(0.001)
	force_update_transform()
	on_floor = collided_with_floor
	on_wall = collided_with_wall
	on_ceil = collided_with_ceil
	if was_on_floor && !on_floor && velocity.dot(up_direction) <= 0.0:
		var snap_collision: KinematicCollision3D = move_and_collide(-up_direction * floor_snap_length, true)
		if snap_collision && DetMath.angle_to_3d(snap_collision.get_normal(), up_direction) <= floor_max_angle:
			move_and_collide(snap_collision.get_travel())
			on_floor = true
			floor_normal = snap_collision.get_normal()
	force_update_transform()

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
	var facing_dir_x: float = DetMath._math.cos(global_facing_dir)
	var target_dir_x: float = DetMath._math.cos(target_dir)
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
