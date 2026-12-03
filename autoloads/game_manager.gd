extends Node
class_name GameManager

var _is_paused: bool = false

func is_paused() -> bool:
	return _is_paused

func set_paused(paused: bool) -> void:
	_is_paused = paused
	get_tree().paused = paused
	EventBus.game_paused.emit(paused)
