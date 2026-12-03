extends Area3D
class_name CombatHitboxComponent

@export var damage: float = 20.0
var _hitbox_monitoring: bool = false

func set_hitbox_monitoring(active: bool) -> void:
	_hitbox_monitoring = active
	monitoring = active

func _on_body_entered(body: Node3D) -> void:
	if not _hitbox_monitoring:
		return
	var enemy: Node3D = body as Node3D
	if enemy and enemy.is_in_group("enemy"):
		if enemy.has_method("take_damage"):
			enemy.take_damage(damage, owner)
