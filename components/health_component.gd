extends Node
class_name HealthComponent

signal health_changed(old_value: float, new_value: float)
signal died()

@export var max_hp: float = 100.0
var current_hp: float = 100.0

func _ready() -> void:
	current_hp = max_hp

func take_damage(amount: float) -> void:
	var old: float = current_hp
	current_hp = clamp(current_hp - amount, 0.0, max_hp)
	health_changed.emit(old, current_hp)
	if current_hp <= 0.0:
		died.emit()

func heal(amount: float) -> void:
	var old: float = current_hp
	current_hp = clamp(current_hp + amount, 0.0, max_hp)
	health_changed.emit(old, current_hp)
