extends CharacterBody3D
class_name Hero

@export var speed: float = 5.0
@export var attack_damage: float = 20.0
@export var attack_cooldown: float = 0.6

var _can_attack: bool = true
var _health: HealthComponent = null
var _combat: CombatHitboxComponent = null

func _ready() -> void:
	_health = get_node_or_null("HealthComponent") as HealthComponent
	_combat = get_node_or_null("CombatHitbox") as CombatHitboxComponent

func _physics_process(delta: float) -> void:
	var input_dir: Vector2 = Vector2.ZERO
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		input_dir.x += 1.0
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		input_dir.x -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		input_dir.y += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		input_dir.y -= 1.0
	input_dir = input_dir.normalized()

	var move_vec: Vector3 = Vector3(input_dir.x, 0.0, input_dir.y) * speed
	velocity = move_vec
	move_and_slide()
	
	if input_dir != Vector2.ZERO:
		var target_basis = Basis(Vector3.UP, -atan2(input_dir.x, input_dir.y))
		global_transform.basis = global_transform.basis.slerp(target_basis, 0.2)

	if Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_ENTER):
		_attack()

func _attack() -> void:
	if not _can_attack:
		return
	_can_attack = false
	if _combat:
		_combat.set_hitbox_monitoring(true)
	await get_tree().create_timer(0.15).timeout
	if _combat:
		_combat.set_hitbox_monitoring(false)
	await get_tree().create_timer(attack_cooldown - 0.15).timeout
	_can_attack = true

func take_damage(amount: float) -> void:
	if _health:
		_health.take_damage(amount)
