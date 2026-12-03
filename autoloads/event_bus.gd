extends Node
class_name EventBus

signal hero_died()
signal enemy_died(enemy: Node3D, xp_reward: float)
signal enemy_aggroed(enemy: Node3D)
signal enemy_aggro_reset(enemy: Node3D)
signal game_paused(paused: bool)
