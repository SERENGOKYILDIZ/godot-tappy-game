class_name GameUI extends Control

@onready var score_label: Label = $MarginContainer/ScoreLabel
@onready var game_over_label: Label = $MarginContainer/GameOverLabel
@onready var press_space_label: Label = $MarginContainer/PressSpaceLabel
@onready var timer: Timer = $Timer
@onready var sound: AudioStreamPlayer = $Sound

var _points: int = 0

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		GameManager.load_main_scene()
	if press_space_label.visible and event.is_action_pressed("power"):
		GameManager.load_main_scene()

func _ready() -> void:
	SignalHub.on_plane_died.connect(on_plane_die)
	SignalHub.on_point_scored.connect(on_point_scored)
	timer.timeout.connect(press_timeout)
	update_score_label()

func on_plane_die() -> void:
	game_over_label.show()
	sound.play()
	timer.start()
	ScoreManager.high_score = _points # set otomatik işi halledecek
	
func on_point_scored() -> void:
	_points += 1
	print("Points : " + str(_points))
	update_score_label()
	
func update_score_label() -> void:
	score_label.text = "%03d" % _points
	
func press_timeout() -> void:
	game_over_label.hide()
	press_space_label.show()
