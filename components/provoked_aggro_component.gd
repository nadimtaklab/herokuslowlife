extends Node
class_name ProvokedAggroComponent

signal aggro_triggered(target: Node3D)
signal aggro_reset()

enum State { PASSIVE, CHASE, RETURN }

@export var chase_speed: float = 4.0
@export var leash_distance: float = 12.0
var state: State = State.PASSIVE
var target: Node3D = null
var spawn_position: Vector3 = Vector3.ZERO

func _ready() -> void:
	spawn_position = get_parent().global_position

func provoke(attacker: Node3D) -> void:
	if state == State.PASSIVE:
		state = State.CHASE
		target = attacker
		aggro_triggered.emit(target)

func reset_aggro() -> void:
	state = State.RETURN
	target = null
	aggro_reset.emit()
