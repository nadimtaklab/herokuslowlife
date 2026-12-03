extends CharacterBody3D
class_name Monster

@export var speed: float = 3.0
@export var max_hp: float = 50.0
@export var close_aggro_range: float = 4.0
@export var attack_range: float = 1.5
@export var damage: float = 10.0

var current_hp: float = 50.0
var state: String = "PASSIVE"
var target: Node3D = null
var spawn_position: Vector3 = Vector3.ZERO
var _health: HealthComponent = null

func _ready() -> void:
	spawn_position = global_position
	_health = get_node_or_null("HealthComponent") as HealthComponent

func _physics_process(delta: float) -> void:
	if state == "PASSIVE":
		var hero = get_tree().get_first_node_in_group("hero") as Node3D
		if hero and global_position.distance_to(hero.global_position) <= close_aggro_range:
			state = "CHASE"
			target = hero

	match state:
		"PASSIVE":
			velocity = Vector3.ZERO
		"CHASE":
			if not is_instance_valid(target):
				state = "PASSIVE"
				target = null
				return
			var dist = global_position.distance_to(target.global_position)
			if dist > 15.0:
				state = "RETURN"
				target = null
			elif dist <= attack_range:
				velocity = Vector3.ZERO
				if target.has_method("take_damage"):
					target.take_damage(damage * delta)
			else:
				var dir = (target.global_position - global_position).normalized()
				velocity = dir * speed
		"RETURN":
			var dir = (spawn_position - global_position).normalized()
			velocity = dir * speed
			if global_position.distance_to(spawn_position) < 0.5:
				state = "PASSIVE"
	move_and_slide()

func take_damage(amount: float, attacker: Node3D = null) -> void:
	current_hp = clamp(current_hp - amount, 0.0, max_hp)
	if state == "PASSIVE" and attacker:
		state = "CHASE"
		target = attacker
	if current_hp <= 0.0:
		queue_free()
