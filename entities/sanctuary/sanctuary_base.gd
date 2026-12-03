extends Area3D
class_name SanctuaryBase

@export var heal_per_second: float = 40.0
var _hero: Hero = null

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _physics_process(delta: float) -> void:
	if _hero:
		var health = _hero.get_node_or_null("HealthComponent") as HealthComponent
		if health:
			health.heal(heal_per_second * delta)

func _on_body_entered(body: Node3D) -> void:
	if body is Hero:
		_hero = body
	elif body is Monster:
		# Make monster walk back to its spawn point gracefully instead of blinking
		if "state" in body:
			body.state = "RETURN"
			body.target = null

func _on_body_exited(body: Node3D) -> void:
	if body is Hero and _hero == body:
		_hero = null
