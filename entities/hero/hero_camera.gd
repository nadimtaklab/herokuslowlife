extends Camera3D
class_name HeroCamera

@export var distance: float = 6.0
@export var height: float = 3.0
@export var follow_speed: float = 8.0

var _target: Node3D = null

func _ready() -> void:
	await get_tree().process_frame
	_target = get_node_or_null("../Hero") as Node3D

func _process(delta: float) -> void:
	if not _target:
		_target = get_node_or_null("../Hero") as Node3D
		if not _target:
			return
	var target_pos: Vector3 = _target.global_position + Vector3(0, height, 0)
	var behind: Vector3 = Vector3(0, 0, distance)
	var desired: Vector3 = target_pos + behind
	global_position = global_position.lerp(desired, follow_speed * delta)
	look_at(_target.global_position + Vector3(0, 0.5, 0), Vector3.UP)
