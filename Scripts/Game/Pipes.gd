class_name Pipes extends Node2D

const SPEED: float = 120

@onready var upper: Area2D = $Upper
@onready var lower: Area2D = $Lower
@onready var laser: Area2D = $Laser
@onready var score_sound: AudioStreamPlayer = $ScoreSound

func _ready() -> void:
	upper.body_entered.connect(pipes_body_entered)
	lower.body_entered.connect(pipes_body_entered)
	laser.body_exited.connect(laser_body_exited)
	SignalHub.on_plane_died.connect(on_plane_die)

func _physics_process(delta: float) -> void:
	position.x -= SPEED * delta
	
func pipes_body_entered(body: Node2D) -> void:
	if body is Tabby:
		body.die()
		
func laser_body_exited(body: Node2D) -> void:
	if body is Tabby:
		score_sound.play()
		disconnect_laser()
		SignalHub.emit_on_point_scored()
		
func on_plane_die() -> void:
	disconnect_laser()
	
func disconnect_laser() -> void:
	if laser.body_exited.is_connected(laser_body_exited):
		laser.body_exited.disconnect(laser_body_exited)
