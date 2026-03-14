extends Control

func _ready() -> void:
	await get_tree().create_timer(1.0).timeout # Tek satır yazarak otomatik 1 saniye bekliyoruz
	GameManager.change_to_next()
